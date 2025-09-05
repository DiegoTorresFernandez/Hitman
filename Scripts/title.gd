extends Node3D

var done = false

func _ready():
	get_window().unresizable = true

func _process(_delta: float) -> void:
	$character_helen/AnimationPlayer.play("Sit")
	if $AnimationPlayer.current_animation == "":
		$AnimationPlayer.play("TEXTANIM")

func _input(event: InputEvent) -> void:
	if (not done) and (event is not InputEventMouseMotion):
		done = true
		$AnimationPlayer.play("GETREADY")
		await $AnimationPlayer.animation_finished
		GlobalSignal.emit_signal("change_scene", "res://Scenes/Levels/Tutorial/tutorial_nest.tscn")
