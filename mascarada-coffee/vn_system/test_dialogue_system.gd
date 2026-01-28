extends Node2D

@export var dialogue_system: DialogueSystem
@export var test_dialogue: DialogueResource
@export var dialogue_if_client_stayed: DialogueResource
@export var client_sprite: Sprite2D
@export var fade_in_black_screen: Control

func _ready() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(fade_in_black_screen, "modulate", Color.TRANSPARENT, 0.4)
	await tween.finished
	dialogue_system.start_dialogue(test_dialogue)
	await dialogue_system.dialogue_finished
	var client_left: bool = dialogue_system.dialogue_system_flags["client_left"]
	if (!client_left):
		dialogue_system.start_dialogue(dialogue_if_client_stayed)
	else:
		client_sprite.queue_free()
