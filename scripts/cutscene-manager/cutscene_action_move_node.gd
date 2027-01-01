extends CutsceneAction
class_name CutsceneActionMoveNode

var target : Node2D
var destination : Vector2
var origin : Vector2

func _init (target_: Node2D, destination_: Vector2, duration_: float) -> void:
	super(duration_)
	self.target = target_
	self.destination = destination_

func _on_start (_cutscene: Cutscene) -> void:
	if is_instance_valid(self.target):
		self.origin = self.target.global_position

func _on_update (weight: float) -> void:
	if is_instance_valid(self.target):
		self.target.global_position = self.origin.lerp(self.destination, weight)
