extends Node2D
class_name Ingrediente

@export var drink_id:int
@export var drink_name:String
@export var imagen: Texture2D:
	set(value):
		imagen = value
		if is_inside_tree():
			_actualizar_sprite_y_colision()

@export var audio_list: Array = [preload("uid://ck3fks4b7glvn"),preload("uid://81psb6vacgw2"),preload("uid://codthd2iugh3i"),preload("uid://c5lyum8em2ghm")]

@onready var sprite: Sprite2D = $Sprite2D
@onready var area: Area2D = $Area2D
@onready var collision: CollisionShape2D = $Area2D/CollisionShape2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


signal ingrediente_seleccionado(drink_id,drink_name)
var activo: bool = true

func _ready() -> void:
	_actualizar_sprite_y_colision()

#region Visuales Imagen

func _actualizar_sprite_y_colision() -> void:
	if not imagen:
		return
		
	sprite.texture = imagen
	await get_tree().process_frame
	
	# Obtener el tamaño real de la textura
	var texture_size = imagen.get_size()
	
	# Ajustar la CollisionShape2D al tamaño de la textura
	if collision.shape is RectangleShape2D:
		collision.shape.size = texture_size
	else:
		# Crear un nuevo RectangleShape2D si no existe
		var new_shape = RectangleShape2D.new()
		new_shape.size = texture_size
		collision.shape = new_shape

func set_activo(estado: bool) -> void:
	activo = estado
	
	if activo:
		sprite.modulate = Color(1, 1, 1, 1)  # Normal
		area.input_pickable = true
	else:
		sprite.modulate = Color(0.5, 0.5, 0.5, 0.5)  # Gris y semi-transparente
		area.input_pickable = false

#endregion

#region Signals

func _on_area_2d_input_event(_viewport, event: InputEvent, _shape_idx) -> void:
	if not activo:
		return
	
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("ingrediente_seleccionado",drink_id,drink_name)
		_random_container()
		audio_stream_player_2d.play()
		print("mouse hizo click")


func _on_area_2d_mouse_entered() -> void:
	if not activo:
		return
	
	sprite.modulate = Color(1.2, 1.2, 1.2)
	print("mouse entro a mi imagen")


func _on_area_2d_mouse_exited() -> void:
	if activo:
		sprite.modulate = Color(1, 1, 1)
	else:
		sprite.modulate = Color(0.5, 0.5, 0.5, 0.5)
	print("mouse salio de mi imagen")
#endregion

func _random_container():
	var audio = audio_list.pick_random()
	audio_stream_player_2d.stream = audio
