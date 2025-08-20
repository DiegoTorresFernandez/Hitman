extends Node2D

func _ready() -> void:
	GlobalSignal.connect("fade_in", fade_in)
	GlobalSignal.connect("fade_out", fade_out)

func fade_in():
	$AnimationPlayer.play("Fade In")

func fade_out():
	$AnimationPlayer.play("Fade Out")
