extends Node

signal toggle_clip()
signal change_scene(scene_path)
signal fade_in()
signal fade_out()
signal kill(target: CharacterBody2D)
signal dialogue_done()

func _ready() -> void:
	GlobalSignal.connect("change_scene", change_current_scene)
	
func change_current_scene(path):
	GlobalSignal.emit_signal("fade_in")
	await wait(0.5)
	get_tree().change_scene_to_file(path)

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
