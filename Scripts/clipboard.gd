extends Node3D

var is_up = false

func _ready() -> void:
	GlobalSignal.connect("toggle_clip", toggle_clip)

func toggle_clip():
	if is_up:
		$ClipAnim.play("Down")
	else:
		$ClipAnim.play("Up")
	is_up = not is_up
