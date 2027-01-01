extends CutsceneAction
class_name CutsceneActionZoomCamera

# Relative to the gameplay zoom: 2.0 zooms in, 0.5 zooms out
var factor : float
var origin : Vector2
var destination : Vector2
var camera : Camera2D

func _init (factor_: float, duration_: float) -> void:
	super(duration_)
	self.factor = factor_

func _on_start (cutscene: Cutscene) -> void:
	self.camera = cutscene.camera
	self.origin = self.camera.zoom
	self.destination = cutscene.base_zoom * self.factor

func _on_update (weight: float) -> void:
	self.camera.zoom = self.origin.lerp(self.destination, weight)
