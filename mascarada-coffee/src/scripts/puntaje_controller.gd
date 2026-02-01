extends Node
class_name Puntaje

var points_for_good_ending: int = 4
var total_points: int = 0

func aumentar_puntaje() -> void:
	total_points =+ 1

func puntaje() -> int:
	return total_points

func definir_final() -> bool:
	return total_points >= points_for_good_ending
