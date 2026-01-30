extends Control
class_name DialogueSystem

signal dialogue_finished
signal drink_requested
signal character_sprite_change(new_sprite: Resource)

@onready var dialogue_box_scene = "res://vn_system/balloon.tscn"
@onready var extra_data = {}
var current_dialogue_balloon: DialogueBalloon
var current_character_data: CharacterData

func _ready() -> void:
	DialogueManager.get_current_scene = func(): return self
	DialogueManager.dialogue_ended.connect(_on_dialogue_finished)
	DialogueManager.got_dialogue.connect(_on_dialogue_obtained)
	drink_requested.connect(_on_drink_requested)
	
func start_dialogue(dialogue: DialogueResource):
	current_dialogue_balloon = DialogueManager.show_dialogue_balloon_scene(dialogue_box_scene, dialogue, "", [self])

func _on_dialogue_finished(_resource: DialogueResource):
	dialogue_finished.emit()

func _on_drink_requested():
	current_dialogue_balloon.queue_free()

func _on_drink_served(drink: Trago):
	pass
	
func _on_dialogue_obtained(dialogue_line: DialogueLine):
	current_character_data = CharacterRepository.GetCharacterData(dialogue_line.character)
	if (current_character_data != null):
		dialogue_line.text = "[color=#" + current_character_data.text_color.to_html() + "]" + dialogue_line.text + "[/color]"
	
		
