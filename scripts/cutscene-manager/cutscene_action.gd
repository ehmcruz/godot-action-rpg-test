class_name CutsceneAction

signal signal_finished (action: CutsceneAction)

var dependency : CutsceneAction = null
# Seconds to wait after the dependency ends, or after the cutscene starts if there is no dependency
var delay : float = 0.0
var duration : float = 0.0
var elapsed : float = 0.0
var transition : Tween.TransitionType = Tween.TRANS_SINE
var easing : Tween.EaseType = Tween.EASE_IN_OUT

func _init (duration_: float) -> void:
	self.duration = maxf(duration_, 0.0)

# Start at an absolute time of the timeline
func at (seconds: float) -> CutsceneAction:
	self.dependency = null
	self.delay = seconds
	return self

# Start "delay_" seconds after another action ends
func after (action: CutsceneAction, delay_: float = 0.0) -> CutsceneAction:
	self.dependency = action
	self.delay = delay_
	return self

func start (cutscene: Cutscene) -> void:
	self.elapsed = 0.0
	self._on_start(cutscene)
	self.update(0.0)

func update (delta: float) -> void:
	self.elapsed = minf(self.elapsed + delta, self.duration)

	var weight : float = 1.0
	if self.elapsed < self.duration:
		weight = Tween.interpolate_value(0.0, 1.0, self.elapsed, self.duration, self.transition, self.easing)

	self._on_update(weight)

	if self.elapsed >= self.duration:
		self.signal_finished.emit(self)

# Interface implemented by the derived classes
func _on_start (_cutscene: Cutscene) -> void:
	pass

func _on_update (_weight: float) -> void:
	pass
