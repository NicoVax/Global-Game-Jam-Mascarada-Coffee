extends CanvasLayer

@onready var main: CanvasLayer = $"../Main"
@onready var credits: CanvasLayer = $"."

const UI_BOTON_DENEGAR = preload("res://_assets/audio/sfx/UI/UI_Boton_Denegar.mp3")

func _on_back_menu_2_pressed() -> void:
	AudioController.play_sfx(UI_BOTON_DENEGAR, "UI")
	main.show()
	credits.hide()
