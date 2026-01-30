extends Node2D

var origen = Vector2(1189.0, 170.0)
var destino = Vector2(968.0, 1197.0)
@export var velocidad := 1600.0

@onready var sprite_2d: Sprite2D = $Sprite2D
signal show_recipes()


func _ready():
	position = origen


func mover(des):
	var distancia := position.distance_to(des)
	var duracion := distancia / velocidad
	var tween := create_tween()
	tween.tween_property(self, "position", des, duracion)
	tween.finished.connect(_al_llegar)


func _al_llegar():
	if(position == destino):
		emit_signal("show_recipes")
			

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		mover(destino)
	


func _on_area_2d_mouse_entered() -> void:
	sprite_2d.modulate = Color(1.2, 1.2, 1.2)


func _on_area_2d_mouse_exited() -> void:
	sprite_2d.modulate = Color(1, 1, 1)


func _on_drink_recipes_big_hide_recipes() -> void:
	mover(origen)
