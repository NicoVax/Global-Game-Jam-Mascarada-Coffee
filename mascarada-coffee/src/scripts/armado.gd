extends Node2D

@onready var vaso: Node2D = $Vaso


func agregarPrimerLiquido():
	vaso.mostrarLiquido1()

func agregarSegundoLiquido():
	vaso.mostrarLiquido2()
