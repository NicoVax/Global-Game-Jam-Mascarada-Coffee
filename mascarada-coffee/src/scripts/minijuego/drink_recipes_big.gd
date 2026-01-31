extends Node2D

var origen = Vector2(1010.0,1578.0)
var destino = Vector2(1004.0,552.0)
var velocidad := 1600.0
var animacion_en_proceso := false

@onready var sprite_2d: Sprite2D = $Sprite2D
signal hide_recipes()


func _ready():
	position = origen


func mover(des):
	if animacion_en_proceso:
		return

	animacion_en_proceso = true

	var distancia := position.distance_to(des)
	var duracion := distancia / velocidad

	var tween := create_tween()
	tween.tween_property(self, "position", des, duracion)
	tween.finished.connect(func():
		animacion_en_proceso = false
		_al_llegar()
	)


func _on_drink_recipes_small_show_recipes() -> void:
	mover(destino)
	
func _al_llegar():
	if(position == origen):
		emit_signal("hide_recipes")

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		mover(origen)
