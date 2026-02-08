# ingredientes_database.gd
extends Node

## Enum con todos los ingredientes disponibles en el juego
enum Ingredientes {
	NINGUNO = 0,
	# Alcoholes
	FERNET = 1,
	RON = 2,
	WHISKY = 3,
	TEQUILA = 4,
	VODKA = 5,
	
	# Misceláneos
	ENCENDEDOR = 6,
	NAFTA = 7,
	FRASCO_POLVO = 8,
	HIELO = 9,
	NIEVE = 10,
	ORBE_OLVIDO = 11,
	
	# Bebidas
	GASEOSA = 12,
	CAFE = 13,
	JUGO = 14,
}

## Categorías de ingredientes
enum Categoria {
	ALCOHOL,
	BEBIDA,
	MISCELANEO
}

## Metadata de cada ingrediente
class IngredienteData:
	var id: Ingredientes
	var nombre: String
	var categoria: Categoria
	var imagen_path: String
	
	func _init(_id: Ingredientes, _nombre: String, _categoria: Categoria, _imagen: String = ""):
		id = _id
		nombre = _nombre
		categoria = _categoria
		imagen_path = _imagen

## Base de datos de ingredientes
var ingredientes_data: Dictionary = {}

func _ready() -> void:
	_inicializar_ingredientes()

func _inicializar_ingredientes() -> void:
	# Alcoholes
	_registrar(Ingredientes.FERNET, "Fernet", Categoria.ALCOHOL)
	_registrar(Ingredientes.VODKA, "Vodka", Categoria.ALCOHOL)
	_registrar(Ingredientes.RON, "Ron", Categoria.ALCOHOL)
	_registrar(Ingredientes.WHISKY, "Whisky", Categoria.ALCOHOL)
	_registrar(Ingredientes.TEQUILA, "Tequila", Categoria.ALCOHOL)
	
	# Bebidas
	_registrar(Ingredientes.GASEOSA, "Gaseosa", Categoria.BEBIDA)
	_registrar(Ingredientes.JUGO, "Jugo", Categoria.BEBIDA)
	_registrar(Ingredientes.CAFE, "Cafe", Categoria.BEBIDA)
	
	# Misceláneos
	_registrar(Ingredientes.HIELO, "Hielo", Categoria.MISCELANEO)
	_registrar(Ingredientes.ENCENDEDOR, "Encendedor", Categoria.MISCELANEO)
	_registrar(Ingredientes.NAFTA, "Nafta", Categoria.MISCELANEO)
	_registrar(Ingredientes.FRASCO_POLVO, "Frasco de polvo", Categoria.MISCELANEO)
	_registrar(Ingredientes.NIEVE, "Nieve", Categoria.MISCELANEO)
	_registrar(Ingredientes.ORBE_OLVIDO, "Orbe de olvido", Categoria.MISCELANEO)
	


func _registrar(id: Ingredientes, nombre: String, categoria: Categoria) -> void:
	ingredientes_data[id] = IngredienteData.new(id, nombre, categoria)

## Obtiene el nombre de un ingrediente por su ID
func get_nombre(id: Ingredientes) -> String:
	if ingredientes_data.has(id):
		return ingredientes_data[id].nombre
	return "Desconocido"

## Obtiene la categoría de un ingrediente
func get_categoria(id: Ingredientes) -> Categoria:
	if ingredientes_data.has(id):
		return ingredientes_data[id].categoria
	return Categoria.MISCELANEO

## Obtiene la ruta de la imagen de un ingrediente
func get_imagen_path(id: Ingredientes) -> String:
	if ingredientes_data.has(id):
		return ingredientes_data[id].imagen_path
	return ""

## Obtiene todos los ingredientes de una categoría
func get_ingredientes_por_categoria(categoria: Categoria) -> Array[Ingredientes]:
	var resultado: Array[Ingredientes] = []
	for id in ingredientes_data.keys():
		if ingredientes_data[id].categoria == categoria:
			resultado.append(id)
	return resultado

## Verifica si un ingrediente existe
func existe(id: Ingredientes) -> bool:
	return ingredientes_data.has(id)
