extends Node2D

@onready var dialogue_system = $VN_System
@onready var dialogue = load("res://dialogues/primer_dia_alma_1.dialogue")
@onready var minigame = $Minijuego


func _ready():
	minigame.deshabilitar_juego()
	dialogue_system.drink_requested.connect(_on_drink_requested)
	dialogue_system.start_dialogue(dialogue)
	
func _on_drink_requested():
	minigame.habilitar_juego()
