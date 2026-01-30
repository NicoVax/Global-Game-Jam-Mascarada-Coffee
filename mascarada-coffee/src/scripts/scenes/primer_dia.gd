extends Level

@onready var dialogue_system = $VN_System
@onready var first_dialogue = load("res://dialogues/primer_dia_alma_1.dialogue")
@onready var second_dialogue = load("res://dialogues/primer_dia_alma_2.dialogue")
@onready var minigame = $Minijuego
@onready var shaders: CanvasLayer = $Shaders

@export var trago1:Trago
@export var music: AudioStream
@export var force_restart := false
@export var trago1: Trago
signal succesful_drink_served

func _ready():
	if music:
		AudioController.play_music(music, force_restart)
	minigame.served_coctail.connect(_on_drink_served)
	minigame.deshabilitar_juego()
	dialogue_system.drink_requested.connect(_on_drink_requested)
	dialogue_system.start_dialogue(first_dialogue)
	await dialogue_system.dialogue_finished
	await succesful_drink_served
	dialogue_system.start_dialogue(second_dialogue)
	
func _on_drink_requested():
	minigame.habilitar_juego()

func _on_drink_served(coctail:Trago):
	minigame.deshabilitar_juego()
	if coctail.coincide_con(trago1):
		succesful_drink_served.emit()
	else:
		dialogue_system.extra_data["pronoun"] = "ella"
		dialogue_system.start_dialogue(load("res://dialogues/trago_fallado.dialogue"))
		await dialogue_system.dialogue_finished
		_on_drink_requested()
