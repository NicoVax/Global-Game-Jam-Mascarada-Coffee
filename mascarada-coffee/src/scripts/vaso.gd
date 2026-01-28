extends Node2D

@onready var primer_liquido: ColorRect = $PrimerLiquido
@onready var segundo_liquido: ColorRect = $SegundoLiquido

func mostrarLiquido1():
	primer_liquido.show()

func mostrarLiquido2():
	segundo_liquido.show()
