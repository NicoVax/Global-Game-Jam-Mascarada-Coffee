extends CanvasLayer

@onready var day: ColorRect = $Day
@onready var evening: ColorRect = $Evening
@onready var night: ColorRect = $Night
@onready var temblor: ColorRect = $Temblor


func _ready():
	set_state("day")

func set_state(state: String):
	day.visible = false
	evening.visible = false
	night.visible = false
	temblor.visible = false

	match state:
		"day":
			day.visible = true
		"evening":
			evening.visible = true
		"night":
			night.visible = true
		"temblor":
			temblor.visible = true
