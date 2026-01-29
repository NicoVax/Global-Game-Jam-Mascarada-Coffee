extends Node

@onready var shaker: Node2D = $Shaker
@onready var coctail_ingredients: VBoxContainer = $Coctail_ingredients


func agregarPrimerLiquido():
	shaker.mostrarLiquido1()

func agregarSegundoLiquido():
	shaker.mostrarLiquido2()
