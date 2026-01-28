extends Node2D
class_name Ingrediente

@export var drink_id:int
@export var drink_name:String

signal ingrediente_seleccionado(drink_id,drink_name)

func _on_area_2d_input_event(_viewport, event: InputEvent, _shape_idx) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("ingrediente_seleccionado",drink_id,drink_name)
		print("mouse hizo click")


func _on_area_2d_mouse_entered() -> void:
	print("mouse entro a mi imagen")


func _on_area_2d_mouse_exited() -> void:
	print("mouse salio de mi imagen")
