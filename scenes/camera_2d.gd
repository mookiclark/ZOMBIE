extends Camera2D

# Master toggle
@export var zoom_enabled: bool = true
@export var allow_mouse_wheel_zoom: bool = true

# Snapped zoom levels (designer-friendly)
@export var default_zoom: float = 1.0
@export var zoom_levels: Array[float] = [0.75, 1.0, 1.5]
@export var zoom_lerp_speed := 8.0

# Optional free/debug zoom (mouse wheel)
@export var free_zoom_step := 0.1
@export var min_zoom := 0.5
@export var max_zoom := 3.0

# Internal state
var zoom_index := 0
var target_zoom := 1.0


func _ready() -> void:
	# Clamp index in case array was edited
	#zoom_index = clamp(zoom_index, 0, zoom_levels.size() - 1)
	
	target_zoom = default_zoom
	zoom = Vector2(target_zoom, target_zoom)


func _unhandled_input(event: InputEvent) -> void:
	if not zoom_enabled:
		return

	if event is InputEventMouseButton and event.pressed:
		match event.button_index:
			MOUSE_BUTTON_WHEEL_UP:
				if allow_mouse_wheel_zoom:
					apply_free_zoom(-free_zoom_step)
			MOUSE_BUTTON_WHEEL_DOWN:
				if allow_mouse_wheel_zoom:
					apply_free_zoom(free_zoom_step)
			MOUSE_BUTTON_MIDDLE:
				cycle_zoom()


func _process(delta: float) -> void:
	if not zoom_enabled:
		return

	# Keyboard / action-based snapped zoom
	if Input.is_action_just_pressed("zoom_in"):
		step_zoom(1)
	elif Input.is_action_just_pressed("zoom_out"):
		step_zoom(-1)

	# Smooth zoom interpolation
	var desired := Vector2(target_zoom, target_zoom)
	zoom = zoom.lerp(desired, zoom_lerp_speed * delta)


func step_zoom(direction: int) -> void:
	if zoom_levels.is_empty():
		return

	zoom_index = clamp(zoom_index + direction, 0, zoom_levels.size() - 1)
	target_zoom = zoom_levels[zoom_index]


func cycle_zoom() -> void:
	if zoom_levels.is_empty():
		return

	zoom_index = (zoom_index + 1) % zoom_levels.size()
	target_zoom = zoom_levels[zoom_index]


func apply_free_zoom(amount: float) -> void:
	var value: float = clamp(target_zoom + amount, min_zoom, max_zoom)
	target_zoom = value
