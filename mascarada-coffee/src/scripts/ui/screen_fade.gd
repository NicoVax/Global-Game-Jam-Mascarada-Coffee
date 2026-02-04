extends Control

signal transition_finished

@onready var background: ColorRect = $CanvasLayer/Background
@onready var label: Label = $CanvasLayer/Label

var fade_time := 1.0
var hold_time := 4.5

var day_1 : String = "Día 1"
var day_2 : String = "Día 2"
var day_3 : String = "Día 3"
var finish_day : String = "Fin del Juego"

func _ready():
	background.visible = false
	label.modulate.a = 0

func play_day_transition(day_text: String):
	if day_text != "Fin del Juego":
		var sonido = preload("res://_assets/audio/sfx/inicio_dia_1.mp3")
		AudioController.play_sfx(sonido,"SFX")
	label.text = day_text
	background.visible = true
	label.modulate.a = 0
	
	var tween := create_tween()
	
	#Fade in en el texto de la label
	tween.tween_property(label, "modulate:a", 1.0, fade_time)
	tween.tween_interval(hold_time)
	
	#Fade out en el texto de la label
	tween.tween_property(label, "modulate:a", 0.0, fade_time)

	tween.finished.connect(_on_transition_finished)

func _on_transition_finished():
	background.visible = false
	emit_signal("transition_finished")
