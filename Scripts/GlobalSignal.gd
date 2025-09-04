extends Node

@warning_ignore("unused_signal")
signal toggle_clip()
@warning_ignore("unused_signal")
signal change_scene(scene_path)
@warning_ignore("unused_signal")
signal fade_in()
@warning_ignore("unused_signal")
signal fade_out()
@warning_ignore("unused_signal")
signal kill(target: CharacterBody2D)
@warning_ignore("unused_signal")
signal dialogue_done()

func _ready() -> void:
	GlobalSignal.connect("change_scene", change_current_scene)
	
func change_current_scene(path):
	GlobalSignal.emit_signal("fade_in")
	await wait(0.5)
	get_tree().change_scene_to_file(path)

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
