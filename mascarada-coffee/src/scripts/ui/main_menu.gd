extends Control

class_name MainMenu

@onready var main: CanvasLayer = $Main
@onready var options: CanvasLayer = $Options
@onready var credits: CanvasLayer = $Credits


func _on_play_button_pressed() -> void:
	LevelManager.load_level(1)
	deactivate()
	
func _on_options_button_pressed() -> void:
	main.hide()
	options.show()

func _on_credits_button_pressed() -> void:
	main.hide()
	credits.show()
		
func _on_exit_button_pressed() -> void:
	get_tree().quit()

func deactivate() -> void:
	hide()
	main.hide()
	set_process(false)
	set_process_unhandled_input(false)
	set_process_input(false)
	
func activate() -> void:
	show()
	main.hide()
	set_process(true)
	set_process_unhandled_input(true)
	set_process_input(true)
