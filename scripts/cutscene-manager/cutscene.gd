class_name Cutscene

signal signal_finished (cutscene: Cutscene)

var actions : Array[CutsceneAction] = []
var pending_actions : Array[CutsceneAction] = []
var running_actions : Array[CutsceneAction] = []
var end_times : Dictionary[CutsceneAction, float] = {}
var elapsed : float = 0.0
var running : bool = false
var camera : Camera2D = null
var base_zoom : Vector2 = Vector2.ONE

func add (action: CutsceneAction) -> CutsceneAction:
	assert(!self.actions.has(action), "Action added twice")
	assert(action.dependency == null or self.actions.has(action.dependency), "Add the dependency first")
	self.actions.append(action)
	action.signal_finished.connect(self._on_action_finished)
	return action

func start (camera_: Camera2D) -> void:
	self.camera = camera_
	self.base_zoom = camera_.zoom
	self.elapsed = 0.0
	self.end_times.clear()
	self.running_actions.clear()
	self.pending_actions = self.actions.duplicate()
	self.running = true
	self._start_ready_actions()

func update (delta: float) -> void:
	if !self.running:
		return

	self.elapsed += delta

	for action: CutsceneAction in self.running_actions.duplicate():
		action.update(delta)

	self._start_ready_actions()

	if self.pending_actions.is_empty() and self.running_actions.is_empty():
		self.running = false
		self.signal_finished.emit(self)

func _start_ready_actions () -> void:
	var started : bool = true

	# Repeats because an instant action can release another one in the same frame
	while started:
		started = false

		for action: CutsceneAction in self.pending_actions.duplicate():
			if self._is_ready(action):
				self.pending_actions.erase(action)
				self.running_actions.append(action)
				action.start(self)
				started = true

func _is_ready (action: CutsceneAction) -> bool:
	var reference_time : float = 0.0

	if action.dependency != null:
		if !self.end_times.has(action.dependency):
			return false

		reference_time = self.end_times[action.dependency]

	return self.elapsed >= reference_time + action.delay

func _on_action_finished (action: CutsceneAction) -> void:
	self.running_actions.erase(action)
	self.end_times[action] = self.elapsed
