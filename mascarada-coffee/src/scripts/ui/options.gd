extends CanvasLayer

@onready var main: CanvasLayer = $"../Main"
@onready var options: CanvasLayer = $"."

@onready var music_slider: HSlider = $MarginContainer/MarginContainer/GridContainer/MusicSlider
@onready var sfx_slider: HSlider = $MarginContainer/MarginContainer/GridContainer/SFXSlider
@onready var dialogue_slider: HSlider = $MarginContainer/MarginContainer/GridContainer/DialogueSlider
@onready var ui_slider: HSlider = $MarginContainer/MarginContainer/GridContainer/UISlider

func _ready():
	music_slider.value = AudioController.get_volume("Music")
	sfx_slider.value = AudioController.get_volume("SFX")
	dialogue_slider.value = AudioController.get_volume("Dialogue")
	ui_slider.value = AudioController.get_volume("UI")

func _on_music_slider_value_changed(value: float) -> void:
	AudioController.set_music_volume(value)

func _on_sfx_slider_value_changed(value: float) -> void:
	AudioController.set_sfx_volume(value)

func _on_dialogue_slider_value_changed(value: float) -> void:
	AudioController.set_dialogue_volume(value)

func _on_ui_slider_value_changed(value: float) -> void:
	AudioController.set_ui_volume(value)

func _on_back_menu_pressed() -> void:
	main.show()
	options.hide()
