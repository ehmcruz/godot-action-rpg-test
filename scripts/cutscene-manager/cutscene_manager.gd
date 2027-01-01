extends Node
class_name CutsceneManager

signal signal_cutscene_started (cutscene: Cutscene)
signal signal_cutscene_finished (cutscene: Cutscene)

var current_cutscene : Cutscene = null
var camera : Camera2D = null
var saved_zoom : Vector2
var saved_rotation : float
var saved_ignore_rotation : bool

func is_playing () -> bool:
	return self.current_cutscene != null

func play (cutscene: Cutscene) -> bool:
	if self.is_playing():
		return false

	# The game camera lives inside the SubViewport, not in the root viewport
	self.camera = game_manager.world.get_viewport().get_camera_2d()
	self.saved_zoom = self.camera.zoom
	self.saved_rotation = self.camera.rotation
	self.saved_ignore_rotation = self.camera.ignore_rotation
	self.camera.ignore_rotation = false
	self._set_gameplay_enabled(false)

	self.current_cutscene = cutscene
	cutscene.signal_finished.connect(self._on_cutscene_finished, CONNECT_ONE_SHOT)
	self.signal_cutscene_started.emit(cutscene)
	cutscene.start(self.camera)
	return true

# Physics step, because characters are physics bodies
func _physics_process (delta: float) -> void:
	if self.is_playing():
		self.current_cutscene.update(delta)

func _set_gameplay_enabled (enabled: bool) -> void:
	var player : Player = game_manager.player
	player.set_physics_process(enabled)
	player.set_process_input(enabled)
	self.camera.set_process(enabled)

	if !enabled and player.state != Player.State.Attack:
		player.state = Player.State.Idle

		match player.dir:
			Character.Direction.Up:
				player.anim.play("idle_up")
			Character.Direction.Down:
				player.anim.play("idle_down")
			_:
				player.anim.play("idle_right")

func _on_cutscene_finished (cutscene: Cutscene) -> void:
	self.camera.zoom = self.saved_zoom
	self.camera.rotation = self.saved_rotation
	self.camera.ignore_rotation = self.saved_ignore_rotation
	self._set_gameplay_enabled(true)
	self.current_cutscene = null
	self.signal_cutscene_finished.emit(cutscene)
