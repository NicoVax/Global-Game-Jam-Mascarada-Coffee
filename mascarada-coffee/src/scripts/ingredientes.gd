extends Node2D

@onready var alcoholes: Node2D = $Alcoholes
@onready var bebidas: Node2D = $Bebidas

signal alcohol()
signal bebdia()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	alcoholes.alcohol_usado.connect(_on_alcohol_seleccionado)
	bebidas.bebida_usada.connect(_on_bebida_seleccionado)
	bebidas.ocultar()

func _on_alcohol_seleccionado(drink_id:int,_drink_name):
	emit_signal("alcohol",drink_id)
	
func _on_bebida_seleccionado(drink_id:int,_drink_name):
	emit_signal("bebdia",drink_id)

func abilitarBebidas():
	bebidas.mostrar()

func bloquearBebidas():
	bebidas.ocultar()

func bloquearAlcoholes():
	alcoholes.ocultar()
