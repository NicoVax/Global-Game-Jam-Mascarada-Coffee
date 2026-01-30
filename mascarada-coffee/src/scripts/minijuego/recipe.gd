extends Control

@export var title: String = ""
@export var ingredients: String = ""
@export var desc: String = ""

@onready var title_recipe: Label = $MarginContainer/PanelContainer/VBoxContainer/HBoxContainer/title_recipe
@onready var ingredients_recipe: Label = $MarginContainer/PanelContainer/VBoxContainer/HBoxContainer/ingredients_recipe
@onready var desc_recipe: Label = $MarginContainer/PanelContainer/VBoxContainer/desc_recipe

func _ready() -> void:
	title_recipe.text = title
	ingredients_recipe.text = ingredients
	desc_recipe.text = desc
