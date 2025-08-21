extends CharacterBody2D

@onready var model := find_character_model()

func find_character_model() -> Node:
	var subviewport := $SubViewportContainer/SubViewport
	for child in subviewport.get_children():
		if child.name.begins_with("character_"):
			return child
	return null

@export var walk_points: Array[Vector4] = []  # X, Y = position; Z = pause time; W = rotation
@export var walk_speed: float = 100.0

var current_point := 0
var facing_right := true
var is_dead := false
var pause_timer := 0.0
var is_pausing := false

var model_rotation_right = deg_to_rad(90)
var model_rotation_left = deg_to_rad(-90)

@export var is_target = false

func _ready() -> void:
	if is_target:
		self.name = "TARGET"
	GlobalSignal.connect("kill", die)
	if walk_points.size() > 0:
		var start = walk_points[0]
		global_position = Vector2(start.x, start.y)
		model.rotation.y = start.w

func _process(delta: float) -> void:
	if is_dead or walk_points.size() < 2:
		return

	if is_pausing:
		pause_timer -= delta
		if pause_timer <= 0.0:
			is_pausing = false
		else:
			return  # Still pausing, skip movement
	else:
		var target = walk_points[current_point]
		var target_pos = Vector2(target.x, target.y)
		var direction = (target_pos - global_position).normalized()
		var distance = walk_speed * delta

		# Update facing direction
		if direction.x != 0:
			facing_right = direction.x > 0

		# Move character
		if global_position.distance_to(target_pos) <= distance:
			global_position = target_pos
			is_pausing = target.z > 0.0
			pause_timer = target.z
			model.rotation.y = target.w
			current_point = (current_point + 1) % walk_points.size()
		else:
			global_position += direction * distance
			model.rotation.y = model_rotation_right if facing_right else model_rotation_left

	# Play walk animation
	model.get_node("AnimationPlayer").play("Walk")

func die(target: CharacterBody2D):
	print("Comparing ", self, " to ", target)
	if target == self and not is_dead:
		is_dead = true
		model.rotation.y = 0
		model.get_node("AnimationPlayer").play("Die")
