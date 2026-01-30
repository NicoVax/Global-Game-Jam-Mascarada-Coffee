extends CanvasLayer

@onready var main: CanvasLayer = $"../Main"
@onready var options: CanvasLayer = $"."

func _on_back_menu_pressed() -> void:
	main.show()
	options.hide()
