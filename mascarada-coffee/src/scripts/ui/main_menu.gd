extends Control

class_name MainMenu

@onready var main: CanvasLayer = $Main
@onready var options: CanvasLayer = $Options
@onready var credits: CanvasLayer = $Credits
@onready var screen_fade: Control = $ScreenFade
@onready var background: CanvasLayer = $Background

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func _on_play_button_pressed() -> void:
	audio_stream_player.stop()
	screen_fade.transition_finished.connect(
		func():
			LevelManager.load_level(1),
		CONNECT_ONE_SHOT
	)

	deactivate()
	screen_fade.play_day_transition("Día 1")
	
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
	background.hide()
	set_process(false)
	set_process_unhandled_input(false)
	set_process_input(false)
	
	
func activate() -> void:
	show()
	main.hide()
	set_process(true)
	set_process_unhandled_input(true)
	set_process_input(true)
