extends CanvasLayer

const SFX_UI_BACK := preload("res://_assets/audio/sfx/UI/UI_Boton_Denegar.mp3")
const SFX_UI_HOVER := preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")
const SFX_UI_ENTER := preload("res://_assets/audio/sfx/UI/UI_Boton_Confirmar.mp3")

@onready var options: CanvasLayer = $Options
@onready var menu: CanvasLayer = $Menu
var opciones_abierto = false

func resume():
	get_tree().paused = false
	menu.hide()

func pause():
	get_tree().paused = true
	menu.show()

func press_pause():
	if Input.is_action_just_pressed("salir_menu") and !get_tree().paused and !opciones_abierto :
		pause()
		AudioController.play_sfx(SFX_UI_BACK, "UI")
	elif Input.is_action_just_pressed("salir_menu") and get_tree().paused and !opciones_abierto:
		resume()

func _on_back_to_game_button_pressed() -> void:
	AudioController.play_sfx(SFX_UI_ENTER, "UI")
	resume()

func _on_options_button_pressed() -> void:
	AudioController.play_sfx(SFX_UI_ENTER, "UI")
	menu.hide()
	options.show()
	opciones_abierto = true
	

func _on_exit_button_pressed() -> void:
	AudioController.play_sfx(SFX_UI_BACK, "UI")
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_back_to_game_button_mouse_entered() -> void:
	AudioController.play_sfx(SFX_UI_HOVER, "UI")


func _on_options_button_mouse_entered() -> void:
	AudioController.play_sfx(SFX_UI_HOVER, "UI")


func _on_exit_button_mouse_entered() -> void:
	AudioController.play_sfx(SFX_UI_HOVER, "UI")

func _process(delta: float) -> void:
	press_pause()
	delta = delta
