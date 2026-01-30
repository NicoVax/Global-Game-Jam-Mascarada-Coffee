extends Level

@onready var dialogue_system = $VN_System
@onready var first_dialogue = load("res://dialogues/primer_dia_alma_1.dialogue")
@onready var second_dialogue = load("res://dialogues/primer_dia_alma_2.dialogue")
@onready var shaders: CanvasLayer = $Shaders
@export var music: AudioStream
@export var force_restart := false
@onready var correct_drink_dialogue = load("res://dialogues/alma_reaccion_caliente.dialogue")
@onready var wrong_drink_dialogue = load("res://dialogues/alma_reaccion_nublado.dialogue")
@onready var final_dialogue = load("res://dialogues/primer_dia_final.dialogue")
@onready var minigame = $Fondo/Minijuego
@onready var make_drink_button: Button = $"Fondo/Ir a hacer trago"
@onready var animation_player = $AnimationPlayer
@export var correct_drink: Trago
signal succesful_drink_served

func _ready():
	make_drink_button.pressed.connect(_make_drink_button_clicked)
	make_drink_button.hide()
	if music:
		AudioController.play_music(music, force_restart)
	minigame.deshabilitar_juego()
	dialogue_system.drink_requested.connect(_drink_requested)
	minigame.served_coctail.connect(_on_first_drink_served)
	dialogue_system.start_dialogue(first_dialogue)
	await succesful_drink_served
	minigame.served_coctail.disconnect(_on_first_drink_served)
	minigame.served_coctail.connect(_on_second_drink_served)
	dialogue_system.start_dialogue(second_dialogue)
	await succesful_drink_served
	dialogue_system.start_dialogue(final_dialogue)
	
func _drink_requested():
	minigame.habilitar_juego()
	make_drink_button.show()
	
func _make_drink_button_clicked():
	make_drink_button.hide()
	animation_player.play("new_animation")
	
func _on_first_drink_served(coctail:Trago):
	animation_player.play_backwards("new_animation")
	await animation_player.animation_finished
	minigame.deshabilitar_juego()
	succesful_drink_served.emit()

func _on_second_drink_served(coctail: Trago):
	animation_player.play_backwards("new_animation")
	await animation_player.animation_finished
	minigame.deshabilitar_juego()
	if coctail.coincide_con(correct_drink):
		dialogue_system.start_dialogue(correct_drink_dialogue)
		await dialogue_system.dialogue_finished
		succesful_drink_served.emit()
	else:
		dialogue_system.start_dialogue(wrong_drink_dialogue)
		await dialogue_system.dialogue_finished
		succesful_drink_served.emit()
	
	
