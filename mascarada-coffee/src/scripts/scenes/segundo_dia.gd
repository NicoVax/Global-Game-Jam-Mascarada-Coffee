extends Level

const SFX_UI_HOVER := preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")
const SFX_UI_ENTER := preload("res://_assets/audio/sfx/UI/UI_Boton_Confirmar.mp3")

@onready var aka: AnimatedSprite2D = $"Fondo/A-ka"
@onready var inspectora = $Fondo/Inspectora
@onready var dialogue_system = $VN_System
@onready var minigame = $Fondo/Minijuego
@onready var make_drink_button: Button = $"Fondo/Ir a hacer trago"
@onready var animation_player = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var interactive: AudioStreamInteractive = audio_stream_player.stream
@onready var screen_fade: Control = $ScreenFade

@onready var fondo: Sprite2D = $Fondo
@onready var barra: Sprite2D = $Fondo/Barra


var playback: AudioStreamPlaybackInteractive

@export var force_restart := false
@export var first_correct_drink: Trago
@export var second_correct_drink: Trago
@export var aka_entry_dialogue: DialogueResource
@export var aka_entry_dialogue_continued: DialogueResource
@export var aka_bebiendo : DialogueResource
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
	_bar_de_noche()
	audio_stream_player.play()
	playback = audio_stream_player.get_stream_playback()
	var tween = get_tree().create_tween()
	await tween.tween_property(aka, "modulate", Color.WHITE, 1).finished
	dialogue_system.start_dialogue(aka_entry_dialogue)
	await dialogue_system.dialogue_finished
	aka.play("aka_grateful")
	dialogue_system.start_dialogue(aka_entry_dialogue_continued)
	await switched_to_bar
	playback.switch_to_clip(2)
	dialogue_system.start_dialogue(aka_bebiendo)
	await dialogue_system.dialogue_finished
	if (served_drink.coincide_con(first_correct_drink)):
		playback.switch_to_clip(3)
		aka.play("aka_broken_mask_1")
		dialogue_system.start_dialogue(aka_first_drink_correct_dialogue)
		PuntajeController.aumentar_puntaje()
	else:
		playback.switch_to_clip(1)
		aka.play("aka_angry")
		dialogue_system.start_dialogue(aka_first_drink_wrong_dialogue)
	await switched_to_bar
	playback.switch_to_clip(2)
	dialogue_system.start_dialogue(aka_bebiendo)
	await dialogue_system.dialogue_finished
	if (served_drink.coincide_con(second_correct_drink)):
		playback.switch_to_clip(3)
		aka.play("aka_broken_mask_2")
		PuntajeController.aumentar_puntaje()
		dialogue_system.start_dialogue(aka_second_drink_correct_dialogue)
	else:
		playback.switch_to_clip(1)
		aka.play("aka_angry")
		dialogue_system.start_dialogue(aka_second_drink_wrong_dialogue)
	await dialogue_system.dialogue_finished
	tween = get_tree().create_tween()
	await tween.tween_property(aka, "modulate", Color.TRANSPARENT, 1).finished
	playback.switch_to_clip(1)
	dialogue_system.start_dialogue(amalia_entry_dialogue)
	inspectora.show()
	animation_player.play_backwards("change_npc")
	await get_tree().create_timer(1).timeout
	await switched_to_bar
	dialogue_system.start_dialogue(amalia_drink_dialogue)
	await dialogue_system.dialogue_finished
	day_finished.emit()
	audio_stream_player.stop()
	screen_fade.transition_finished.connect(
		func():
			LevelManager.load_level(3),
		CONNECT_ONE_SHOT
	)

	screen_fade.play_day_transition("Día 3")
	
func initialize_scene():
	make_drink_button.pressed.connect(_make_drink_button_clicked)
	make_drink_button.hide()
	minigame.deshabilitar_juego()
	dialogue_system.drink_requested.connect(_drink_requested)
	minigame.served_coctail.connect(_drink_served)
	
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
	
	
func _bar_de_dia():
	fondo.texture = load("res://_assets/art/background/Esc_Cafe_Día_A.png")
	barra.texture = load("res://_assets/art/background/Esc_Cafe_Día_B.png")
	minigame.cambiar_fondo(load("res://_assets/art/background/Fondo_Mini1.png"))
	
func _bar_de_tarde():
	fondo.texture = load("res://_assets/art/background/Esc_Cafe_Tarde_A.png")
	barra.texture = load("res://_assets/art/background/Esc_Cafe_Tarde_B.png")
	minigame.cambiar_fondo(load("res://_assets/art/background/Fondo_Mini2.png"))
	
func _bar_de_noche():
	fondo.texture = load("res://_assets/art/background/Esc_Cafe_Noche_A.png")
	barra.texture = load("res://_assets/art/background/Esc_Cafe_Noche_B.png")
	minigame.cambiar_fondo(load("res://_assets/art/background/Fondo_Mini3.png"))
	


func _on_ir_a_hacer_trago_mouse_entered() -> void:
	AudioController.play_sfx(SFX_UI_HOVER, "UI")
