extends Node2D

signal used_alcohol()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for ingrediente in get_children():
		if ingrediente is Ingrediente:
			_conectar_ingrediente(ingrediente)
			print("me conecte a:", IngredientesDB.get_nombre(ingrediente.drink_id) )
			deshabilitar_ingredientes()

func _conectar_ingrediente(ingrediente: Ingrediente):
	ingrediente.ingrediente_seleccionado.connect(_on_ingrediente_seleccionado)

func _on_ingrediente_seleccionado(drink_id:IngredientesDB.Ingredientes):
	emit_signal("used_alcohol",drink_id)
	print("Alcohol: ",IngredientesDB.get_nombre(drink_id))

func deshabilitar_ingredientes() -> void:
	for ingrediente in get_children():
		if ingrediente is Ingrediente:
			ingrediente.set_activo(false)
