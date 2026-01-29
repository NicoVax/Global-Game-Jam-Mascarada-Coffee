extends CanvasLayer

@onready var main: CanvasLayer = $"../Main"
@onready var options: CanvasLayer = $"."

func _process(delta: float) -> void:
	press_esc()
	delta = delta

func press_esc():
	if Input.is_action_just_pressed("ui_cancel"):
		main.show()
		options.hide()
