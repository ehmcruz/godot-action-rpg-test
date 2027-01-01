extends CutsceneAction
class_name CutsceneActionRotateCamera

var degrees : float
var origin : float
var camera : Camera2D

func _init (degrees_: float, duration_: float) -> void:
	super(duration_)
	self.degrees = degrees_

func _on_start (cutscene: Cutscene) -> void:
	self.camera = cutscene.camera
	self.origin = self.camera.rotation_degrees

func _on_update (weight: float) -> void:
	self.camera.rotation_degrees = lerpf(self.origin, self.degrees, weight)
