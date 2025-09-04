extends Node3D

func _ready() -> void:
	$player_finale/AnimationPlayer.play("Hold")
	$character_helen/AnimationPlayer.play("Hold")
	$AnimationPlayer.play("End")
	await GlobalSignal.wait(11.85)
	$boom.play()
	await $AnimationPlayer.animation_finished
	$Gunshot.play()
	$player_finale/AnimationPlayer.play("Die")
	$AnimationPlayer.play("Fade")
	await $AnimationPlayer.animation_finished
	GlobalSignal.change_current_scene("res://Scenes/3D/title.tscn")
