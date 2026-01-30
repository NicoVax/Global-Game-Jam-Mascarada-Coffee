extends Level

@onready var dialogue_system = $VN_System
@onready var dialogue = load("res://dialogues/primer_dia_alma_1.dialogue")
@onready var minigame = $Minijuego
@onready var shaders: CanvasLayer = $Shaders

@export var trago1:Trago
@export var music: AudioStream
@export var force_restart := false

func _ready():
	minigame.served_coctail.connect(_on_drink_served)
	minigame.deshabilitar_juego()
	dialogue_system.drink_requested.connect(_on_drink_requested)
	dialogue_system.start_dialogue(dialogue)
	if music:
		AudioController.play_music(music, force_restart)
	
func _on_drink_requested():
	minigame.habilitar_juego()

func _on_drink_served(coctail:Trago):
	minigame.deshabilitar_juego()
	if coctail.coincide_con(trago1):
		print("Trago exitoso")
	else:
		print("Trago desastrozo")
