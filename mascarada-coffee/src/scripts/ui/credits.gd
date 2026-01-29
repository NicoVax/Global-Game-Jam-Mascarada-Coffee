extends CanvasLayer

@onready var main: CanvasLayer = $"../Main"
@onready var credits: CanvasLayer = $"."


func _on_back_menu_2_pressed() -> void:
	main.show()
	credits.hide()
