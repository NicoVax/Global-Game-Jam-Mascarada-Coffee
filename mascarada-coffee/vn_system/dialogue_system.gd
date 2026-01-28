extends Control
class_name DialogueSystem

signal dialogue_finished

@onready var dialogue_box_scene = "res://vn_system/balloon.tscn"
@onready var dialogue_system_flags = {}

func _ready() -> void:
	DialogueManager.get_current_scene = func(): return self
	DialogueManager.dialogue_ended.connect(_on_dialogue_finished)
	DialogueManager.got_dialogue.connect(_on_dialogue_obtained)
	
func start_dialogue(dialogue: DialogueResource):
	DialogueManager.show_dialogue_balloon_scene(dialogue_box_scene, dialogue, "", [self])

func _on_dialogue_finished(resource: DialogueResource):
	dialogue_finished.emit()

func _on_dialogue_obtained(dialogue_line: DialogueLine):
	if dialogue_line.character == "Mujer de la Media Mascara":
		dialogue_line.text = "[color=white]" + dialogue_line.text + "[/color]"
