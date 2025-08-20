extends Camera2D

# Parameters
var sway_amplitude: float = 25     # Max sway in pixels
var sway_amp = sway_amplitude #changes frequently
var sway_speed: float = 1         # How fast the noise evolves
var lag_speed: float = 3.0          # Crosshair catch-up speed

# Internal state
var target_position: Vector2
var time_accumulator: float = 0.0
var noise := FastNoiseLite.new()

var focused = false
var focused_sway = 10
var time_focused := 0.0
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
	if focused and time_focused < MAX_FOCUS_TIME:
		sway_amp = focused_sway
		time_focused += delta
		$"../Crosshair/TextureProgressBar".value = 100 - (100 * (time_focused/MAX_FOCUS_TIME))
		if time_focused > MAX_FOCUS_TIME:
			focused = false
			sway_amp = sway_amplitude
	
	time_accumulator += delta

	# Generate smooth directional sway using noise
	var sway_offset = Vector2(
		noise.get_noise_1d(time_accumulator * sway_speed),
		noise.get_noise_1d(time_accumulator * sway_speed + 100.0)
	) * sway_amp

	# Update target position
	var mouse_pos = get_viewport().get_mouse_position()
	target_position = mouse_pos + sway_offset

	# Smoothly interpolate crosshair toward target
	var crosshair = $"../Crosshair"
	crosshair.global_position = crosshair.global_position.lerp(target_position, delta * lag_speed)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("LMB"):
		fire()
	if event.is_action_pressed("RMB"):
		focused = true
	elif event.is_action_released("RMB"):
		focused = false
		time_focused = 0

func fire():
	$"../Gunshot".play()
	var hits = $"../Crosshair/Hitbox".get_overlapping_bodies()
	for object in hits:
		if object.name == "TARGET":
			print("Win!")
	$"Load Fade".fade_in()
