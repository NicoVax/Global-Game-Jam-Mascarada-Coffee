extends Level

@onready var npc: Sprite2D = $Fondo/NPC
@onready var dialogue_system = $VN_System
@onready var minigame = $Fondo/Minijuego
@onready var make_drink_button: Button = $"Fondo/Ir a hacer trago"
@onready var animation_player = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var interactive: AudioStreamInteractive = audio_stream_player.stream

var playback: AudioStreamPlaybackInteractive

@export var force_restart := false
@export var first_correct_drink: Trago
@export var second_correct_drink: Trago
@export var aka_entry_dialogue: DialogueResource
@export var aka_first_drink_correct_dialogue: DialogueResource
@export var aka_first_drink_wrong_dialogue: DialogueResource
@export var aka_second_drink_correct_dialogue: DialogueResource
@export var aka_second_drink_wrong_dialogue: DialogueResource
@export var amalia_entry_dialogue: DialogueResource
@export var amalia_drink_dialogue: DialogueResource

signal switched_to_minigame
signal switched_to_bar
signal day_finished
var served_drink: Trago

func _ready():
	initialize_scene()
	audio_stream_player.play()
	playback = audio_stream_player.get_stream_playback()
	dialogue_system.start_dialogue(aka_entry_dialogue)
	await switched_to_bar
	if (served_drink.coincide_con(first_correct_drink)):
		dialogue_system.start_dialogue(aka_first_drink_correct_dialogue)
		PuntajeController.aumentar_puntaje()
	else:
		dialogue_system.start_dialogue(aka_first_drink_wrong_dialogue)
	await switched_to_bar
	if (served_drink.coincide_con(second_correct_drink)):
		PuntajeController.aumentar_puntaje()
		dialogue_system.start_dialogue(aka_second_drink_correct_dialogue)
	else:
		dialogue_system.start_dialogue(aka_second_drink_wrong_dialogue)
	await dialogue_system.dialogue_finished
	_npc_leave()
	dialogue_system.start_dialogue(amalia_entry_dialogue)
	_change_npc_image("res://_assets/art/npc/inspectora.png")
	_npc_arrive()
	await get_tree().create_timer(1).timeout
	await switched_to_bar
	dialogue_system.start_dialogue(amalia_drink_dialogue)
	await dialogue_system.dialogue_finished
	day_finished.emit()
	
func initialize_scene():
	make_drink_button.pressed.connect(_make_drink_button_clicked)
	make_drink_button.hide()
	minigame.deshabilitar_juego()
	dialogue_system.drink_requested.connect(_drink_requested)
	minigame.served_coctail.connect(_drink_served)
	dialogue_system.character_enter(_on_character_enter)
	
func _drink_requested():
	minigame.habilitar_juego()
	make_drink_button.show()

func _drink_served(trago: Trago):
	animation_player.play_backwards("new_animation")
	await animation_player.animation_finished
	minigame.deshabilitar_juego()
	served_drink = trago
	switched_to_bar.emit()

func _make_drink_button_clicked():
	make_drink_button.hide()
	animation_player.play("new_animation")
	await animation_player.animation_finished
	switched_to_minigame.emit()
	
func _npc_leave():
	animation_player.play("change_npc")
	await animation_player.animation_finished
	
func _npc_arrive():
	npc.scale = Vector2(1,1)
	animation_player.play_backwards("change_npc")
	
func _change_npc_image(npc_texture):
	npc.texture = load(npc_texture)
	
