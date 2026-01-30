extends Control
class_name UI

@onready var SFX_BUS_ID = AudioServer.get_bus_index("SFX")
@onready var Musica_BUS_ID = AudioServer.get_bus_index("Musica")
@onready var menu: Control = %Menu

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		menu.visible = !menu.visible

func _on_music_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(Musica_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(Musica_BUS_ID, value < .05)

func _on_sfx_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(SFX_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(SFX_BUS_ID, value < .05)
