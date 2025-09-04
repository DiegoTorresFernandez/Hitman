extends Node2D

func _ready() -> void:
	$AnimationPlayer.play("Credits")
func _process(delta: float) -> void:
	await $AnimationPlayer.animation_finished
	GlobalSignal.change_current_scene("res://Scenes/3D/title.tscn")
