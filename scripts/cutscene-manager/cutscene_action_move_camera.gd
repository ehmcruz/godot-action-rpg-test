extends CutsceneAction
class_name CutsceneActionMoveCamera

var destination : Vector2
var origin : Vector2
var camera : Camera2D

func _init (destination_: Vector2, duration_: float) -> void:
	super(duration_)
	self.destination = destination_

func _on_start (cutscene: Cutscene) -> void:
	self.camera = cutscene.camera
	self.origin = self.camera.global_position

func _on_update (weight: float) -> void:
	self.camera.global_position = self.origin.lerp(self.destination, weight)
