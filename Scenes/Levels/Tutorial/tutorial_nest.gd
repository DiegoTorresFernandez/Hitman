extends Node3D

func _ready() -> void:
	DialogueManager.show_example_dialogue_balloon(load("res://Dialogue/Tutorial.dialogue"))
	await DialogueManager.dialogue_ended
	GlobalSignal.emit_signal("dialogue_done")
