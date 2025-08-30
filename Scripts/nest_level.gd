extends Node3D

@export var levelname: String

@export var next_scene: String

@export var helen_dialogue: String

@export var helen_animation: String

var talking = true

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	DialogueManager.show_example_dialogue_balloon(load("res://Dialogue/"+levelname+".dialogue"))
	await DialogueManager.dialogue_ended
	GlobalSignal.emit_signal("dialogue_done")

func _process(_delta: float) -> void:
	if has_node("character_helen"):
		$character_helen.get_node("AnimationPlayer").play(helen_animation)
