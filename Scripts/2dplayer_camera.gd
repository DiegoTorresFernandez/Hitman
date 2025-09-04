extends Camera2D

# Parameters
var sway_amplitude: float = 50     # Max sway in pixels
var sway_amp = sway_amplitude #changes frequently
var sway_speed: float = 2         # How fast the noise evolves
var lag_speed: float = 3.0          # Crosshair catch-up speed

# Internal state
var target_position: Vector2
var time_accumulator: float = 0.0
var noise := FastNoiseLite.new()

var focused = false
var focused_sway = 10
var FOCUS_TIME = 3
var MAX_FOCUS_TIME = 3

func _ready() -> void:
	GlobalSignal.emit_signal("fade_out")
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	target_position = get_viewport().get_mouse_position()

	# Configure FastNoiseLite
	noise.seed = randi()
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	noise.frequency = 0.5  # Lower = smoother motion
	noise.fractal_octaves = 3
	noise.fractal_type = FastNoiseLite.FRACTAL_FBM

func _process(delta: float) -> void:
	if focused and FOCUS_TIME > 0:
		sway_amp = focused_sway
		FOCUS_TIME -= delta
		$"../Crosshair/TextureProgressBar".value = (100 * (FOCUS_TIME / MAX_FOCUS_TIME))
		if FOCUS_TIME <= 0:
			focused = false
			sway_amp = sway_amplitude
	elif not focused and FOCUS_TIME <= MAX_FOCUS_TIME:
		sway_amp = sway_amplitude
		FOCUS_TIME += delta
		$"../Crosshair/TextureProgressBar".value = (100 * (FOCUS_TIME / MAX_FOCUS_TIME))

	time_accumulator += delta
	var sway_offset = Vector2(
		noise.get_noise_1d(time_accumulator * sway_speed),
		noise.get_noise_1d(time_accumulator * sway_speed + 100.0)
	) * sway_amp

	var mouse_pos = get_viewport().get_mouse_position()
	target_position = mouse_pos + sway_offset

	var crosshair = $"../Crosshair"
	crosshair.global_position = crosshair.global_position.lerp(target_position, delta * lag_speed)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("LMB"):
		fire()
	if event.is_action_pressed("RMB") and FOCUS_TIME >= MAX_FOCUS_TIME:
		focused = true
	elif event.is_action_released("RMB"):
		focused = false

func fire():
	var result = "Target Missed."
	$"../Gunshot".play()
	$"../Music".stop()
	
	var hits = $"../Crosshair/Hitbox".get_overlapping_bodies()
	for object in hits:
		print("I hit: ", object)
		
		if object.name == "TARGET":
			result = "Target Eliminated."
			GlobalSignal.emit_signal("kill", object)
		
		elif object.name.begins_with("NPC"):
			result = "Innocent Killed."
			GlobalSignal.emit_signal("kill", object)
	
	$"Load Fade".fade_in()
	await wait(1)
	$CanvasLayer.show()
	$"CanvasLayer/Final Text".text = result
	await wait(3)
	
	if result != "Target Eliminated.":
		get_tree().reload_current_scene()
	else:
		GlobalSignal.emit_signal("change_scene", $"..".next_scene)


func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
