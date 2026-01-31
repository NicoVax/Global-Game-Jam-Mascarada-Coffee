extends Node2D

@onready var alcohols: Node2D = $Alcoholic_drinks
@onready var drinks: Node2D = $Drinks
@onready var miscellaneous: Node2D = $Miscellaneous

signal used_ingrdient(drink_id: int)

func _ready() -> void:
	alcohols.used_alcohol.connect(_on_selected_alcohol)
	drinks.used_drink.connect(_on_selected_drink)
	miscellaneous.misc_used.connect(_on_misc_selected)

#region Signals

func _on_selected_alcohol(drink_id:int,drink_name:String):
	emit_signal("used_ingrdient",drink_id,drink_name)
	
func _on_selected_drink(drink_id:int,drink_name:String):
	emit_signal("used_ingrdient",drink_id,drink_name)

func _on_misc_selected(drink_id:int,drink_name:String):
	emit_signal("used_ingrdient",drink_id,drink_name)

#endregion

#region Ingredientes

func habilitar_ingredientes_iniciales() -> void:
	_set_ingredientes_activos_de_(alcohols,true)
	_set_ingredientes_activos_de_(drinks,true)

func habilitar_todos() -> void:
	_set_ingredientes_activos(true)

func bloquear_todos() -> void:
	_set_ingredientes_activos(false)

func _set_ingredientes_activos(activo: bool) -> void:
	for categoria in [alcohols, drinks, miscellaneous]:
		for ingrediente in categoria.get_children():
			if ingrediente is Ingrediente:
				ingrediente.set_activo(activo)

func _set_ingredientes_activos_de_(categoria:Node2D, activo:bool) -> void:
	for ingrediente in categoria.get_children():
			if ingrediente is Ingrediente:
				ingrediente.set_activo(activo)

#endregion
