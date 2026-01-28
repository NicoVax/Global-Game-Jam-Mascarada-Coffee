extends Control

@export var dialogue: DialogueResource
@export_file_path var balloon: String
var dialogue_line: DialogueLine
var show_next_line = false


func _ready() -> void:
	DialogueManager.show_dialogue_balloon_scene(balloon, dialogue, "start")
	
