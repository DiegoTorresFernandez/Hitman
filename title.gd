extends Node3D

func _process(_delta: float) -> void:
	$character_helen/AnimationPlayer.play("Sit")
	if $AnimationPlayer.current_animation == "":
		$AnimationPlayer.play("TEXTANIM")
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("LMB"):
		$AnimationPlayer.play("GETREADY")
		await $AnimationPlayer.animation_finished
		GlobalSignal.emit_signal("change_scene", "res://Scenes/Levels/Tutorial/tutorial_nest.tscn")
