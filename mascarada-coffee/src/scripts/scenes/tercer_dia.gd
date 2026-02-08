extends Level

const SFX_UI_HOVER := preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")
const SFX_UI_ENTER := preload("res://_assets/audio/sfx/UI/UI_Boton_Confirmar.mp3")

@onready var amalia: Sprite2D = $Fondo/Amalia
@onready var alma = $Fondo/Alma
@onready var dialogue_system = $VN_System
@export var amalia_enter_dialogue: DialogueResource
@export var alma_enter_dialogue: DialogueResource
@export var alma_first_drink_dialogue: DialogueResource
@export var alma_bebiendo : DialogueResource
@export var amalia_interruption_dialogue: DialogueResource
@export var alma_continued_dialogue: DialogueResource
@export var alma_confrontation_ending: DialogueResource
@export var alma_oblivion_ending: DialogueResource
@export var amalia_continued_ending: DialogueResource
@export var amalia_oblivion_route: DialogueResource
@export var amalia_confrontation_ending: DialogueResource
@export var amalia_oblivion_ending: DialogueResource
@onready var screen_fade: Control = $ScreenFade

@onready var barra: Sprite2D = $Fondo/Barra
@onready var fondo: Sprite2D = $Fondo

#@onready var shaders: CanvasLayer = $Shaders
@export var force_restart := false
@onready var minigame = $Fondo/Minijuego
@onready var make_drink_button: Button = $"Fondo/Ir a hacer trago"
@onready var animation_player = $AnimationPlayer

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var interactive: AudioStreamInteractive = audio_stream_player.stream
var playback: AudioStreamPlaybackInteractive

signal switched_to_minigame
signal switched_to_bar
signal day_finished
var served_drink: Trago

@onready var ingredientes_disponibles:Array[IngredientesDB.Ingredientes] = [IngredientesDB.Ingredientes.FERNET,
IngredientesDB.Ingredientes.VODKA,
IngredientesDB.Ingredientes.GASEOSA,IngredientesDB.Ingredientes.FRASCO_POLVO,
IngredientesDB.Ingredientes.HIELO,IngredientesDB.Ingredientes.NIEVE]

@export var correct_first_drink: Trago
@export var confrontation_ending_drink: Trago
@export var oblivion_ending_drink: Trago

func _ready():
	initialize_scene()
	_bar_de_dia()
	audio_stream_player.play()
	playback = audio_stream_player.get_stream_playback()
	amalia.show()
	animation_player.play_backwards("amalia_exit")
	await get_tree().create_timer(1).timeout
	dialogue_system.start_dialogue(amalia_enter_dialogue)
	await dialogue_system.dialogue_finished
	animation_player.play("amalia_exit")
	await animation_player.animation_finished
	alma.show()
	animation_player.play_backwards("alma_exit")
	await get_tree().create_timer(1).timeout
	dialogue_system.start_dialogue(alma_enter_dialogue)
	await dialogue_system.dialogue_finished
	await switched_to_minigame
	_bar_de_tarde()
	await switched_to_bar
	if served_drink.coincide_con(correct_first_drink):
		PuntajeController.aumentar_puntaje()
	dialogue_system.start_dialogue(alma_first_drink_dialogue)
	await dialogue_system.dialogue_finished
	animation_player.play("amalia_interruption")
	await animation_player.animation_finished
	dialogue_system.start_dialogue(amalia_interruption_dialogue)
	await dialogue_system.dialogue_finished
	animation_player.play_backwards("amalia_interruption")
	await get_tree().create_timer(1).timeout
	dialogue_system.start_dialogue(alma_continued_dialogue)
	await dialogue_system.dialogue_finished
	minigame.cambiar_a_un_solo_uso()
	minigame.inicializar_con_ingredientes(ingredientes_disponibles)
	await switched_to_minigame
	_bar_de_noche()
	await switched_to_bar
	playback.switch_to_clip(2)
	dialogue_system.start_dialogue(alma_bebiendo)
	await dialogue_system.dialogue_finished
	if (served_drink.coincide_con(confrontation_ending_drink)):
		playback.switch_to_clip(1)
		dialogue_system.start_dialogue(alma_confrontation_ending)
		PuntajeController.aumentar_puntaje()
	else:
		PuntajeController.aumentar_puntaje()
		PuntajeController.aumentar_puntaje()
		playback.switch_to_clip(3)
		alma.play("alma_no_mask")
		dialogue_system.start_dialogue(alma_oblivion_ending)
	await dialogue_system.dialogue_finished
	alma.hide()
	animation_player.play("alma_exit")
	await animation_player.animation_finished
	animation_player.play_backwards("amalia_exit")
	await get_tree().create_timer(1).timeout
	dialogue_system.start_dialogue(amalia_continued_ending)
	await dialogue_system.dialogue_finished
	if (PuntajeController.definir_final()):
		dialogue_system.start_dialogue(amalia_oblivion_route)
		await switched_to_bar
		dialogue_system.start_dialogue(amalia_oblivion_ending)
		await  dialogue_system.dialogue_finished
	else:
		dialogue_system.start_dialogue(amalia_confrontation_ending)
		await dialogue_system.dialogue_finished
	day_finished.emit()
	audio_stream_player.stop()
	screen_fade.transition_finished.connect(
		func():
			LevelManager.load_level(4),
		CONNECT_ONE_SHOT
	)
	screen_fade.play_day_transition("Fin del Juego")
	
func initialize_scene():

	alma.hide()
	amalia.hide()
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

	
