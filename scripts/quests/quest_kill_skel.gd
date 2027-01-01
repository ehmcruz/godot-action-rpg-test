extends Quest
class_name Quest_KillSkel

var boss_scene = preload("res://scenes/characters/enemy.tscn")
var boss : Enemy = null

func _init () -> void:
	self.id = QuestManager.QuestID.KillSkel
	self.level_of_map[GameManager.MapID.Forest] = GameManager.LevelID.Forest_00
	self.level_of_map[GameManager.MapID.City] = GameManager.LevelID.City_00
	self.boss = self.boss_scene.instantiate()
	self.boss.signal_killed.connect(self._on_boss_killed_received)
	print("quest ", self.id, " created")

func on_level_loaded (level_: Level) -> void:
	var level = level_ as Level_City_00
	if level:
		var boss_position = level.get_node("marker_boss_skel").position
		self.boss.position = boss_position
		level.add_child(self.boss)

func on_level_unloaded (level_: Level) -> void:
	var level = level_ as Level_City_00
	if level:
		level.remove_child(self.boss)

func get_dialogue (character_: Character, level_: Level) -> String:
	if character_ is ElfNpc:
		return "timeline-npc-elf-KillSkel"
	return ""

func _on_boss_killed_received (_character: Character) -> void:
	quest_manager.on_quest_finish()
