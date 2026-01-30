extends Node

@export var sfx_player_count := 8

const MIN_DB := -80.0

var sfx_players: Array[AudioStreamPlayer] = []
var current_sfx_index := 0

var music_bus_index = AudioServer.get_bus_index("Music")
var dialogue_bus_index = AudioServer.get_bus_index("Dialogue")
var sfx_bus_index = AudioServer.get_bus_index("SFX")
var ui_bus_index = AudioServer.get_bus_index("UI")

var music_bus_volume: float = 0.0
var sfx_bus_volume: float = 0.0
var dialogue_bus_volume: float = 0.0
var ui_bus_volume: float = 0.0

@onready var music_player := AudioStreamPlayer.new()

#codigo crossfade
@onready var music_a := AudioStreamPlayer.new()
@onready var music_b := AudioStreamPlayer.new()

var active_player: AudioStreamPlayer
var inactive_player: AudioStreamPlayer

var crossfade_tween: Tween

func _ready():
	add_child(music_player)
	add_child(music_a)
	add_child(music_b)
	
	music_player.bus = "Music"
	music_a.bus = "Music"
	music_b.bus = "Music"
	
	music_player.volume_db = 0.0
	music_a.volume_db = 0.0
	music_b.volume_db = -80.0
	
	active_player = music_a
	inactive_player = music_b
	
	for i in sfx_player_count:
		var p := AudioStreamPlayer.new()
		p.bus = "SFX"
		add_child(p)
		sfx_players.append(p)

func play_music(stream: AudioStream, force_restart: bool = false):
	if music_player.stream != stream:
		music_player.stream = stream
		music_player.play()
		return
	if force_restart:
		music_player.play()


func stop_music():
	music_player.stop()

func _get_player(bus: String) -> AudioStreamPlayer:
	var player := sfx_players[current_sfx_index]
	current_sfx_index = (current_sfx_index + 1) % sfx_players.size()
	player.bus = bus
	return player

func play_sfx(stream: AudioStream, bus := "SFX"):
	var player := _get_player(bus)
	player.stream = stream
	player.play()

func play_sfx_alt(streams: Array[AudioStream], bus := "SFX"):
	if streams.is_empty():
		return
	var choice: AudioStream = streams.pick_random()
	play_sfx(choice, bus)
	
func play_sfx_2d(	stream: AudioStream, global_pos: Vector2, bus: String = "SFX"
) -> void:
	if stream == null:
		return

	var player := AudioStreamPlayer2D.new()
	player.stream = stream
	player.bus = bus
	player.global_position = global_pos
	player.finished.connect(player.queue_free)
	get_tree().current_scene.add_child(player)
	player.play()

func set_music_volume(value: float):
	value = clamp(value, 0.0, 1.0)
	var db := linear_to_db(value)
	if value == 0.0:
		db = MIN_DB	
		
	AudioServer.set_bus_volume_db(music_bus_index, db)	
		
func set_sfx_volume(value: float):
	value = clamp(value, 0.0, 1.0)
	var db := linear_to_db(value)
	if value == 0.0:
		db = MIN_DB

	AudioServer.set_bus_volume_db(sfx_bus_index, db)
	
func set_dialogue_volume(value: float):
	value = clamp(value, 0.0, 1.0)
	var db := linear_to_db(value)
	if value == 0.0:
		db = MIN_DB

	AudioServer.set_bus_volume_db(dialogue_bus_index, db)

func set_ui_volume(value: float):
	value = clamp(value, 0.0, 1.0)
	var db := linear_to_db(value)
	if value == 0.0:
		db = MIN_DB

	AudioServer.set_bus_volume_db(ui_bus_index, db)

func get_volume(bus_name: String) -> float:
	var index := AudioServer.get_bus_index(bus_name)
	if index == -1:
		return 1.0
	return db_to_linear(AudioServer.get_bus_volume_db(index))

func crossfade_to(
	new_stream: AudioStream,
	fade_time: float = 1.0
) -> void:

	if active_player.stream == new_stream:
		return

	if crossfade_tween:
		crossfade_tween.kill()

	inactive_player.stop()
	inactive_player.stream = new_stream
	inactive_player.volume_db = -80.0
	inactive_player.play()

	crossfade_tween = create_tween()

	crossfade_tween.tween_property(
		active_player,
		"volume_db",
		-80.0,
		fade_time
	)

	crossfade_tween.tween_property(
		inactive_player,
		"volume_db",
		0.0,
		fade_time
	)

	crossfade_tween.finished.connect(func():
		active_player.stop()
		_swap_players()
	)

func _swap_players():
	var temp := active_player
	active_player = inactive_player
	inactive_player = temp
