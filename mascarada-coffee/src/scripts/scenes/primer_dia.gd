extends Level

const SFX_UI_HOVER := preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")
const SFX_UI_ENTER := preload("res://_assets/audio/sfx/UI/UI_Boton_Confirmar.mp3")

@onready var fondo: Sprite2D = $Fondo
@onready var barra: Sprite2D = $Fondo/Barra

@onready var npc = $Fondo/Inspectora

@onready var dialogue_system = $VN_System
@export var tutorial_serve_dialogue : DialogueResource
@export var alma_enter_dialogue : DialogueResource
@export var tutorial_begin_dialogue : DialogueResource
@export var tutorial_drink_dialogue : DialogueResource
@export var alma_continued_dialogue : DialogueResource
@export var alma_bebiendo : DialogueResource
@export var correct_drink_dialogue  : DialogueResource
@export var wrong_drink_dialogue : DialogueResource
@export var final_dialogue : DialogueResource
@export var inspectora_dialogue : DialogueResource
@export var final_del_dia : DialogueResource
#@onready var shaders: CanvasLayer = $Shaders
@export var force_restart := false
@onready var minigame = $Fondo/Minijuego
@onready var make_drink_button: Button = $"Fondo/Ir a hacer trago"
@onready var animation_player = $AnimationPlayer
@onready var screen_fade: Control = $ScreenFade

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var interactive: AudioStreamInteractive = audio_stream_player.stream
@onready var alma = $Fondo/Alma
@onready var inspectora = $Fondo/Inspectora
var playback: AudioStreamPlaybackInteractive

@export var correct_drink: Trago
signal switched_to_minigame
signal switched_to_bar
signal day_finished
var served_drink: Trago

func _ready():
	_bar_de_dia()
	initialize_scene()
	audio_stream_player.play()
	playback = audio_stream_player.get_stream_playback()
	dialogue_system.start_dialogue(alma_enter_dialogue)
	await switched_to_minigame
	dialogue_system.start_dialogue(tutorial_begin_dialogue)
	await minigame.cocktail_complete
	dialogue_system.start_dialogue(tutorial_serve_dialogue)
	_bar_de_tarde()
	await switched_to_bar
	dialogue_system.start_dialogue(tutorial_drink_dialogue)
	await dialogue_system.dialogue_finished
	dialogue_system.start_dialogue(alma_continued_dialogue)
	await switched_to_minigame
	_bar_de_noche()
	await switched_to_bar
	playback.switch_to_clip(2)
	dialogue_system.start_dialogue(alma_bebiendo)
	await dialogue_system.dialogue_finished
	if (served_drink.coincide_con(correct_drink)):
		playback.switch_to_clip(3)
		dialogue_system.start_dialogue(correct_drink_dialogue)
		PuntajeController.aumentar_puntaje()
	else:
		playback.switch_to_clip(1)
		dialogue_system.start_dialogue(wrong_drink_dialogue)
	await dialogue_system.dialogue_finished
	var tween = get_tree().create_tween()
	tween.tween_property(alma, "modulate", Color.TRANSPARENT, 1)
	dialogue_system.start_dialogue(final_dialogue)
	await dialogue_system.dialogue_finished
	if (tween.is_running()):
		await tween.finished
	playback.switch_to_clip(1)
	alma.hide()
	inspectora.show()
	_npc_arrive()
	await get_tree().create_timer(1).timeout
	dialogue_system.start_dialogue(inspectora_dialogue)
	await dialogue_system.dialogue_finished
	_npc_leave()
	dialogue_system.start_dialogue(final_del_dia)
	await dialogue_system.dialogue_finished
	day_finished.emit()
	audio_stream_player.stop()
	screen_fade.transition_finished.connect(
		func():
			LevelManager.load_level(2),
		CONNECT_ONE_SHOT
	)

	screen_fade.play_day_transition("Día 2")
	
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
	AudioController.play_sfx(SFX_UI_HOVER, "UI")
	make_drink_button.hide()
	animation_player.play("new_animation")
	await animation_player.animation_finished
	switched_to_minigame.emit()
	
func _npc_leave():
	animation_player.play("change_npc")
	await animation_player.animation_finished
	
func _npc_arrive():
	animation_player.play_backwards("change_npc")
	
func _change_npc_image(npc_texture):
	npc.sprite_frames = load(npc_texture)
	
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
