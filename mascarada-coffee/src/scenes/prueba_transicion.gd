extends Node2D

@onready var animation_player = $AnimationPlayer
func _input(event: InputEvent) -> void:
	if (event.is_action("ui_accept")):
		transicion()


func transicion():
	animation_player.play("new_animation")
