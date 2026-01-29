extends Resource
class_name Trago

const MAX_INGREDIENTES: int = 3

## Lista de IDs de ingredientes agregados
@export var ingredientes: Array[int] = []

## Diccionario auxiliar: ID -> nombre del ingrediente
var nombres_ingredientes: Dictionary = {}

#region Métodos Públicos

## Retorna true si se pudo agregar, false si el trago está lleno
func add_ingrediente(id: int, nombre: String) -> bool:
	if is_completo():
		push_warning("Trago completo, no se puede agregar más ingredientes")
		return false
	
	ingredientes.append(id)
	
	# Guardar el nombre para referencia futura
	if not nombres_ingredientes.has(id):
		nombres_ingredientes[id] = nombre
	
	return true

func is_completo() -> bool:
	return ingredientes.size() >= MAX_INGREDIENTES

func is_vacio() -> bool:
	return ingredientes.is_empty()

func get_cantidad() -> int:
	return ingredientes.size()

## Reinicia el trago
func reset() -> void:
	ingredientes.clear()
	nombres_ingredientes.clear()

## Retorna un diccionario con la cantidad de cada ingrediente
func get_contadores() -> Dictionary:
	var contadores: Dictionary = {}
	for id in ingredientes:
		if contadores.has(id):
			contadores[id] += 1
		else:
			contadores[id] = 1
	return contadores

## Retorna la lista de ingredientes en el orden en que fueron agregados
func get_ingredientes() -> Array[int]:
	return ingredientes.duplicate()

## Retorna los nombres de los ingredientes en orden de agregado
func get_nombres_ordenados() -> Array[String]:
	var nombres: Array[String] = []
	for id in ingredientes:
		nombres.append(nombres_ingredientes.get(id, "???"))
	return nombres

#endregion

#region Comparación de Tragos

## Compara este trago con otro
func coincide_con(otro_trago: Trago) -> bool:
	if otro_trago == null:
		return false
	
	# Debug
	if ingredientes.size() != otro_trago.ingredientes.size():
		push_warning("Aca paso algo raro")
		return false
	
	# Comparar contadores (cantidad de cada ingrediente)
	var mis_contadores = get_contadores()
	var otros_contadores = otro_trago.get_contadores()
	
	# Debug
	if mis_contadores.size() != otros_contadores.size():
		return false
	
	# Verificar que cada ingrediente tenga la misma cantidad
	for id in mis_contadores.keys():
		if not otros_contadores.has(id):
			return false
		if mis_contadores[id] != otros_contadores[id]:
			return false
	
	return true

## Cuenta cuántos ingredientes coinciden parcialmente con otro trago
func get_ingredientes_coincidentes(otro_trago: Trago) -> int:
	if otro_trago == null:
		return 0
	
	var mis_contadores = get_contadores()
	var otros_contadores = otro_trago.get_contadores()
	var coincidencias = 0
	
	for id in mis_contadores.keys():
		if otros_contadores.has(id):
			# Contar la menor cantidad entre ambos
			coincidencias += min(mis_contadores[id], otros_contadores[id])
	
	return coincidencias

#endregion

#region Debug / Testing

## Retorna una representación en string para debug
func _to_string() -> String:
	return "Trago(%s)" % str(ingredientes)

#endregion
