extends Character
class_name ElfNpc

@onready var anim : AnimationPlayer = $animation

func _ready () -> void:
	self.anim.play("idle_down")
