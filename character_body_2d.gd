extends CharacterBody2D


## When a mob dies
signal mob_died(pos: Vector2)
## When a mob is killed by player
signal mob_killed

@export var drop_scene: PackedScene

@onready var animated_sprite = $AnimatedSprite2Dz

@export_group("Mobs Settings")
@export var mobs_hitpoints: int = 6
## The speed the mobs travels
@export var mobs_speed: float = 100
## Not implemented yet. Best handled with resource file?
@export var mobs_type = null


var player: CharacterBody2D
var is_flashing = false

func _ready():
	player = get_tree().get_first_node_in_group("player")


func _physics_process(_delta: float) -> void:
	# Find the direction of the Player & follow them
	var direction: Vector2 = global_position.direction_to(player.global_position)
	velocity = direction * mobs_speed
	move_and_slide()
	
	# Standard multi-line syntax for better readability
	if direction != Vector2.ZERO:
		rotation = direction.angle()


func take_damage(damage_amount: int = 1):
	if mobs_hitpoints <= 0:
		return

	mobs_hitpoints -= damage_amount

	if mobs_hitpoints <= 0:
		die()
	
	if not is_flashing:
		is_flashing = true
		animated_sprite.play("hitflash")
	if mobs_hitpoints == 0:
		die()
	else:
		is_flashing = false


func die():
	mob_killed.emit()
	mob_died.emit(global_position)
	queue_free()
