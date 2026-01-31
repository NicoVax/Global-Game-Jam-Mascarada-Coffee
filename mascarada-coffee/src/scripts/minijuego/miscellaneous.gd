extends Node2D

signal misc_used()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for ingrediente in get_children():
		if ingrediente is Ingrediente:
			_conectar_ingrediente(ingrediente)
			deshabilitar_ingredientes()

func _conectar_ingrediente(ingrediente: Ingrediente):
	ingrediente.ingrediente_seleccionado.connect(_on_ingrediente_seleccionado)

func _on_ingrediente_seleccionado(drink_id:int,drink_name:String):
	emit_signal("misc_used",drink_id,drink_name)
	print("Misc: ",drink_name)

func deshabilitar_ingredientes() -> void:
	for ingrediente in get_children():
		if ingrediente is Ingrediente:
			ingrediente.set_activo(false)
