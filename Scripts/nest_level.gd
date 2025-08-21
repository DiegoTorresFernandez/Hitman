extends Node3D

@export var levelname: String

@export var next_scene: String

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	DialogueManager.show_example_dialogue_balloon(load("res://Dialogue/"+levelname+".dialogue"))
	await DialogueManager.dialogue_ended
	GlobalSignal.emit_signal("dialogue_done")
