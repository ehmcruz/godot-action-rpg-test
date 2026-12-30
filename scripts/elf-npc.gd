extends Character
class_name ElfNpc

var player_in_range : bool = false

@onready var anim : AnimationPlayer = $animation

func _ready () -> void:
	self.anim.play("idle_down")

func interact () -> void:
	var timeline = quest_manager.current_quest.get_dialogue(self, game_manager.current_level)
	Dialogic.start(timeline)

func _unhandled_input (event: InputEvent) -> void:
	if self.player_in_range and event.is_action_pressed("interact"):
		self.interact()

func _on_interaction_area_body_entered (body: Node2D) -> void:
	if body is Player:
		self.player_in_range = true

func _on_interaction_area_body_exited (body: Node2D) -> void:
	if body is Player:
		self.player_in_range = false
