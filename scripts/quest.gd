extends Node
class_name Quest

var id
var level_of_map = { }

func on_level_loaded (level_: Level) -> void:
	pass

func on_level_unloaded (level_: Level) -> void:
	pass

func get_dialogue (character_: Character, level_: Level) -> String:
	return ""