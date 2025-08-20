extends Node3D

var next_scene = "res://Scenes/Levels/Tutorial/tutorial_sniping.tscn"

func _ready() -> void:
	DialogueManager.show_example_dialogue_balloon(load("res://Dialogue/Tutorial.dialogue"))
	await DialogueManager.dialogue_ended
	GlobalSignal.emit_signal("dialogue_done")
