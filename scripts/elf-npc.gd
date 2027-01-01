extends Character
class_name ElfNpc

var player_in_range : bool = false

@onready var anim : AnimationPlayer = $animation

func _ready () -> void:
	self.anim.play("idle_down")

func interact () -> void:
	var timeline = quest_manager.current_quest.get_dialogue(self, game_manager.current_level)
	#Dialogic.start(timeline)
	var cutscene : Cutscene = self.create_cutscene()
	cutscene_manager.play(cutscene)

func create_cutscene () -> Cutscene:
	var cutscene : Cutscene = Cutscene.new()
	var start_position : Vector2 = self.global_position

	var pan : CutsceneAction = cutscene.add(CutsceneActionMoveCamera.new(start_position, 1.5))
	cutscene.add(CutsceneActionZoomCamera.new(2.0, 1.0).at(0.5))
	var walk : CutsceneAction = cutscene.add(CutsceneActionMoveNode.new(self, start_position + Vector2(2.0, 0.0), 2.0).after(pan))
	var turn : CutsceneAction = cutscene.add(CutsceneActionRotateCamera.new(15.0, 1.0).after(walk, 0.5))
	cutscene.add(CutsceneActionRotateCamera.new(0.0, 1.0).after(turn))
	cutscene.add(CutsceneActionZoomCamera.new(1.0, 1.0).after(turn))

	return cutscene

func _unhandled_input (event: InputEvent) -> void:
	if cutscene_manager.is_playing():
		return

	if self.player_in_range and event.is_action_pressed("interact"):
		self.interact()

func _on_interaction_area_body_entered (body: Node2D) -> void:
	if body is Player:
		self.player_in_range = true

func _on_interaction_area_body_exited (body: Node2D) -> void:
	if body is Player:
		self.player_in_range = false
