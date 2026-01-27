extends Node

#level manager va a orquestar la carga de escenas/niveles
#controla que nivel está activo, cuando se carga y cuando se descarga.


#Lista de niveles disponibles (inyectada desde main)
#Cada LevelData contiene metadata y el PackedScene
var levels : Array[LevelData]

#Nodo contenedor, donde se instancian los niveles/escenas
var main_scene : Node2D

#nivel actualmente cargado
var loaded_level : Level

#devuelve el LevelData dado un ID, devuelve null si no encuentra.
func get_level_by_id(level_id : int) -> LevelData:
	var level_returning : LevelData = null
	
	for level : LevelData in levels:
		if level.level_id == level_id :
			level_returning = level

	return level_returning

#Elimina el nivel actualmente cargado del arbol de escenas.
func unload_level() -> void:
	if is_instance_valid(loaded_level):
		loaded_level.queue_free()
	loaded_level = null

#carga el nivel a partir de un id dado
func load_level(level_id : int) -> void:
	#libera el nivel actual
	unload_level()
	
	#obtiene el la data del nivel solicitado
	var level_data = get_level_by_id(level_id)
	
	#validacion, id inexistente
	if not level_data:
		push_error("Level ID inexistente: " + str(level_id))
		return
	
	#validacion, leveldata sin escena asignada
	if not level_data.scene:
		push_error("Level sin escena asignada")
		return

	#instanciación genérica (PackedScene.instantiate devuelve Node)
	var instance: Node = level_data.scene.instantiate()
	
	#devuelve el error si no es de clase level
	if not instance is Level:
		push_error("La escena no extiende Level")
		return

	#se inyecta la metadata en el nivel	
	instance.level_data = level_data
	#se agrega el nivel al contenedor principal
	main_scene.add_child(instance)
	#se guarda la referencia al nivel activo
	loaded_level = instance
