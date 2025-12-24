extends Area2D

signal loot_picked_up(value: int)

# --- Export Variables ----
@export var essence_value: int = 1
@export var magnet_speed: float = 600.0
@export var pickup_distance: float = 10.0

# ---- Node References ----
@onready var essence_animated_sprite = $AnimatedSprite2D

# ---- Magnet State ----
var target: Node2D = null


func _ready():
	# Detect player body touch (instant pickup)
	body_entered.connect(_on_body_entered)

	# Detect magnet area entering
	area_entered.connect(_on_area_entered)

	# Start bounce animation
	essence_animated_sprite.play("bounce")


func _on_body_entered(body):
	if body.is_in_group("player"):
		pickup(body)


func _on_area_entered(area):
	# MagnetArea is an Area2D, not a body
	if area.name == "MagnetArea":
		target = area.get_parent() # Player node


func _physics_process(delta):
	if target == null:
		return

	# Move toward player
	global_position = global_position.move_toward(
		target.global_position,
		magnet_speed * delta
	)

	if global_position.distance_to(target.global_position) <= pickup_distance:
		pickup(target)


func pickup(player):
	emit_signal("loot_picked_up", essence_value)

	# Or direct call if you want:
	# player.add_current_essence(essence_value)

	queue_free()
