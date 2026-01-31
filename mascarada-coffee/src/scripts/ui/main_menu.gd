extends Control

class_name MainMenu

@onready var main: CanvasLayer = $Main
@onready var options: CanvasLayer = $Options
@onready var credits: CanvasLayer = $Credits
@onready var screen_fade: Control = $ScreenFade
@onready var background: CanvasLayer = $Background


const UI_BOTON_CONFIRMAR = preload("res://_assets/audio/sfx/UI/UI_Boton_Confirmar.mp3")
const UI_BOTON_DENEGAR = preload("res://_assets/audio/sfx/UI/UI_Boton_Denegar.mp3")
const UI_BOTON_NEUTRO = preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func _on_play_button_pressed() -> void:
	AudioController.play_sfx(UI_BOTON_CONFIRMAR, "UI")
	audio_stream_player.stop()
	screen_fade.transition_finished.connect(
		func():
			LevelManager.load_level(1),
		CONNECT_ONE_SHOT
	)

	deactivate()
	screen_fade.play_day_transition("Día 1")
	
func _on_options_button_pressed() -> void:
	AudioController.play_sfx(UI_BOTON_CONFIRMAR, "UI")
	main.hide()
	options.show()
	

func _on_credits_button_pressed() -> void:
	AudioController.play_sfx(UI_BOTON_CONFIRMAR, "UI")
	main.hide()
	credits.show()
		
func _on_exit_button_pressed() -> void:
	AudioController.play_sfx(UI_BOTON_CONFIRMAR, "UI")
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


func _on_play_button_mouse_entered() -> void:
	AudioController.play_sfx(UI_BOTON_NEUTRO, "UI")


func _on_options_button_mouse_entered() -> void:
	AudioController.play_sfx(UI_BOTON_NEUTRO, "UI")


func _on_credits_button_mouse_entered() -> void:
	AudioController.play_sfx(UI_BOTON_NEUTRO, "UI")


func _on_exit_button_mouse_entered() -> void:
	AudioController.play_sfx(UI_BOTON_NEUTRO, "UI")
