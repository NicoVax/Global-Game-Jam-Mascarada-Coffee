extends Node

@onready var alma_data: CharacterData = load("res://vn_system/Characters/Alma.tres") 

func GetCharacterData(character_name: String) -> CharacterData: 
	for alma_name in alma_data.names:
		if character_name.to_upper() == alma_name.to_upper():
			return alma_data
	return null
