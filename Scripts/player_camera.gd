extends Camera3D

@export var sensitivity := 0.0025
@export var deadzone_radius := 475
@export var max_pitch := deg_to_rad(60)
@export var min_pitch := deg_to_rad(-60)
@export var min_yaw := deg_to_rad(-60)
@export var max_yaw := deg_to_rad(60)

var pitch := 0.0  # Vertical rotation accumulator
var yaw := 0.0    # Horizontal rotation accumulator

var finished_dialogue = true #true to skip

func _ready():
	GlobalSignal.connect("dialogue_done", wait_for_dialogue)
	# Initialize yaw and pitch from current rotation
	pitch = basis.get_euler().x
	yaw = basis.get_euler().y


func _process(delta):
	var viewport_size := get_viewport().get_visible_rect().size
	var mouse_pos := get_viewport().get_mouse_position()
	var center := viewport_size / 2
	var offset := mouse_pos - center

	if offset.length() > deadzone_radius:
		yaw -= offset.x * sensitivity * delta
		yaw = clamp(yaw, min_yaw, max_yaw)
		pitch -= offset.y * sensitivity * delta
		pitch = clamp(pitch, min_pitch, max_pitch)

		var new_rotation := Vector3(pitch, yaw, 0)
		global_rotation = new_rotation

func _input(event):
	if event.is_action_pressed("LMB"):
		var selection = get_selection(event.position)
		if selection and selection is Node:
			print("Clicked:", selection.name)
			if selection.name == "PICTURE":
				GlobalSignal.emit_signal("toggle_clip")
			elif selection.name == "GUN" and finished_dialogue:
				var next_scene = $"../..".next_scene
				GlobalSignal.emit_signal("change_scene", next_scene)

func get_selection(mouse_pos: Vector2):
	var worldspace = get_world_3d().direct_space_state
	var start = project_ray_origin(mouse_pos)
	var end = project_position(mouse_pos, 100)
	var result = worldspace.intersect_ray(PhysicsRayQueryParameters3D.create(start, end))
	if result.has("collider"):
		return result.collider
	else:
		return null


func wait_for_dialogue():
	finished_dialogue = true
