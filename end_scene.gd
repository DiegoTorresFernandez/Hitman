extends Node3D

func _ready() -> void:
	$player_finale/AnimationPlayer.play("Hold")
	$character_helen/AnimationPlayer.play("Hold")
	$AnimationPlayer.play("End")
	await $AnimationPlayer.animation_finished
	$player_finale/AnimationPlayer.play("Die")
	$AnimationPlayer.play("Fade")
