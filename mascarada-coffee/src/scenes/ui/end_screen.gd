extends Level

const MAIN_MENU_SCENE = "res://addons/dialogue_manager/views/main_view.tscn"

func _go_to_main_menu():
	PuntajeController.reset()
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
