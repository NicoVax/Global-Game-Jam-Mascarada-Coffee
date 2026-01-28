extends Node

@onready var ingredientes: Node2D = $Ingredientes
@onready var armado: Node2D = $Armado


func _ready() -> void:
	ingredientes.alcohol.connect(_on_alcohol_seleccionado)
	ingredientes.bebdia.connect(_on_bebida_seleccionado)


func _on_alcohol_seleccionado(_drink_id):
	ingredientes.bloquearAlcoholes()
	ingredientes.abilitarBebidas()
	armado.agregarPrimerLiquido()

func _on_bebida_seleccionado(_drink_id):
	ingredientes.bloquearBebidas()
	armado.agregarSegundoLiquido()
