extends Node

@onready var shaker: Node2D = $Shaker
@onready var coctail_ingredients: VBoxContainer = $Coctail_ingredients
@onready var entrega: Button = $"../MarginContainer/HBoxContainer/Entrega"
@onready var new_try: Button = $"../MarginContainer/HBoxContainer/New_try"


func agregarPrimerLiquido():
	shaker.mostrarLiquido1()

func agregarSegundoLiquido():
	shaker.mostrarLiquido2()
