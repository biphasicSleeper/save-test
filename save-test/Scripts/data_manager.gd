extends Node

var persistent_data : PersistentData

var save_path := "user://data.tres"

func _ready():
	persistent_data = load("res://Resources/persistent_data.tres")

func save_game():
	ResourceSaver.save(persistent_data, save_path, ResourceSaver.FLAG_BUNDLE_RESOURCES)
	
func load_game():
	if FileAccess.file_exists(save_path):
		persistent_data = ResourceLoader.load(save_path)
	
