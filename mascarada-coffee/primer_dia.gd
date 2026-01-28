extends Node2D

@onready var dialogue_system = $VN_System
@onready var dialogue = load("res://dialogues/primer_dia_alma_1.dialogue")
func _ready():
	dialogue_system.start_dialogue(dialogue)
