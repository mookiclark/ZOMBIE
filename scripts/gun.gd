extends Area2D


# ==== Signals ====
## Gun was fired
signal fired


# ==== Exported Inspector Variables ====
@export_group("Gun Settings")
## Fire Rate of the gun in seconds
@export var fire_rate: float = 0.5
## Gun shoots by itself at the maximum rate
@export var auto_shooting: bool = true

# TODO: weapon range (collisionShape2D.radius?)
#@export var weapon_range: float = 320.0

# ==== Constant Variables ====
const BULLET = preload("res://scenes/bullet.tscn")

# ==== Node References ====
@onready var gun_timer: Timer = $GunTimer
@onready var player = get_parent()
@onready var player_sprite = get_parent().get_node("AnimatedSprite2D")

# ==== State Variables ====
var enemies_in_range: Array = []


func _ready():
	# don't let the timer loop, it restarts after each shot
	gun_timer.one_shot = true


func _physics_process(_delta: float) -> void:
	enemies_in_range = get_overlapping_bodies()
	
	# Triggers the shooting in auto_shooting mode
	if auto_shooting and not player.is_running and enemies_in_range.size() > 0:
		shoot()

	# Only target and rotate if NOT running & target is in range
	if not player.is_running and enemies_in_range.size() > 0:
		var target_enemy = enemies_in_range.front()
		look_at(target_enemy.global_position)
		
		#var player_sprite = get_parent().get_node("AnimatedSprite2D")
		player_sprite.look_at(target_enemy.global_position)
		
		# No rotation needed if sprite image already faces Right
		#player_sprite.rotation += deg_to_rad(90)
	else:
		# If running or no enemies, reset gun to neutral (optional)
		rotation = 0


func shoot():
	if not gun_timer.is_stopped():
		return   # still reloading → can't shoot yet

	var new_bullet = BULLET.instantiate()

	new_bullet.global_position = %shootingpoint.global_position
	new_bullet.global_rotation = %shootingpoint.global_rotation
	get_tree().current_scene.add_child(new_bullet)

	fired.emit()

	# Lock gun until reload finishes
	gun_timer.start(fire_rate)


## Toggle automatic gun shooting on/off
func toggle_auto_mode():
	auto_shooting = not auto_shooting
	print("Auto gun: ", auto_shooting)


func can_shoot() -> bool:
	return gun_timer.is_stopped()
