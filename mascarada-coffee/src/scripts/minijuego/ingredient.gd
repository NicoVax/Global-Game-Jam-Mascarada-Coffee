extends Node2D
class_name Ingrediente

@export var drink_id:int
@export var drink_name:String
@export var audio_list: Array = []
@export var imagen: Texture2D:
	set(value):
		imagen = value
		if is_inside_tree():
			_actualizar_sprite_y_colision()

@onready var sprite: Sprite2D = $Sprite2D
@onready var area: Area2D = $Area2D
@onready var collision: CollisionShape2D = $Area2D/CollisionShape2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


var origen: Vector2
var velocidad: float = 1800.0
var animation_in_progress: bool = false

signal ingrediente_seleccionado(drink_id,drink_name)
var activo: bool = true

func _ready() -> void:
	origen = global_position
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
	
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and !animation_in_progress:
		emit_signal("ingrediente_seleccionado",drink_id,drink_name)
		mover()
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

#region Audio

func _random_container():
	var audio = audio_list.pick_random()
	audio_stream_player_2d.stream = audio
	
func reproducirAudio() -> void:
	if audio_list.size() > 0 :
		_random_container()
		audio_stream_player_2d.play()
	else:
		print("Falto agregar audios")

#endregion

func mover() -> void:
	origen = global_position
	animation_in_progress = true
	var destino := Vector2(840.0, 570.0)

	var rotacion_origen: float = rotation

	var distancia: float = global_position.distance_to(destino)
	var duracion: float = distancia / velocidad

	var tween := create_tween()
	tween.tween_property(self, "global_position", destino, duracion)
	await tween.finished

	tween = create_tween()
	tween.tween_property(self, "rotation", rotacion_origen + PI / 2, 0.1)
	await tween.finished

	reproducirAudio()

	tween = create_tween()
	tween.tween_property(self, "rotation", rotacion_origen, 0.1)
	await tween.finished

	
	distancia = global_position.distance_to(origen)
	duracion = distancia / velocidad

	tween = create_tween()
	tween.tween_property(self, "global_position", origen, duracion)
	await tween.finished
	animation_in_progress = false
