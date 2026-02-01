extends CanvasLayer

const SFX_UI_BACK := preload("res://_assets/audio/sfx/UI/UI_Boton_Denegar.mp3")
const SFX_UI_HOVER := preload("res://_assets/audio/sfx/UI/UI_Boton_Neutro.mp3")
@onready var pause_menu: CanvasLayer = $".."


@onready var menu: CanvasLayer = $"../Menu"
@onready var options: CanvasLayer = $"."

func _on_back_to_pause_menu_button_pressed() -> void:
	options.hide()
	menu.show()
	pause_menu.opciones_abierto = false
	AudioController.play_sfx(SFX_UI_BACK,"UI")

func _on_back_to_pause_menu_button_mouse_entered() -> void:
	AudioController.play_sfx(SFX_UI_HOVER,"UI")

func _on_music_slider_value_changed(value: float) -> void:
	AudioController.set_music_volume(value)

func _on_sfx_slider_value_changed(value: float) -> void:
	AudioController.set_sfx_volume(value)

func _on_dialogue_slider_value_changed(value: float) -> void:
	AudioController.set_dialogue_volume(value)

func _on_ui_slider_value_changed(value: float) -> void:
	AudioController.set_ui_volume(value)
