extends Node

const CHARACTER_DATA_RESOURCE_PATH = "res://vn_system/Characters/"
var character_data_repository: Array[CharacterData]

func _ready() -> void:
	var files = ResourceLoader.list_directory(CHARACTER_DATA_RESOURCE_PATH)
	for file in files:
		var res = load(CHARACTER_DATA_RESOURCE_PATH + file)
		if res == null || res is not CharacterData:
			continue
		character_data_repository.append(res as CharacterData)
		

func GetCharacterData(character_name: String) -> CharacterData: 
	for character_data in character_data_repository:
		if character_data.names.has(character_name):
			return character_data
	return null
