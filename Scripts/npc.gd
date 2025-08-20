extends CharacterBody2D

@onready var model = $SubViewportContainer/SubViewport/character_male

@export var walk_points: Array[Vector2] = []
@export var walk_speed: float = 100.0
var model_rotation_left: float = deg_to_rad(-90)
var model_rotation_right: float = deg_to_rad(90)

var current_point := 0
var facing_right := true  # True = right, False = left

var is_dead := false

func _ready() -> void:
	GlobalSignal.connect("kill", die)
	if walk_points.size() > 0:
		global_position = walk_points[0]


func _process(delta: float) -> void:
	if is_dead or walk_points.size() < 2:
		return

	var target = walk_points[current_point]
	var direction = (target - global_position).normalized()
	var distance = walk_speed * delta

	# Update facing direction
	if direction.x != 0:
		facing_right = direction.x > 0

	# Move character
	if global_position.distance_to(target) <= distance:
		current_point = (current_point + 1) % walk_points.size()
	else:
		global_position += direction * distance

	# Rotate 3D model based on facing direction
	model.rotation.y = model_rotation_right if facing_right else model_rotation_left

	# Play walk animation
	model.get_node("AnimationPlayer").play("Walk")

func die(target: CharacterBody2D):
	if target == self and not is_dead:
		is_dead = true
		model.get_node("AnimationPlayer").play("Die")
