extends Area2D

@export_group("Bullet Settings")
@export var bullet_speed: int = 1000
## How far the bullet travels before being removed from scene
@export var bullet_range: int = 1200
## The amount of damage the bullet does.
@export var bullet_damage: int = 1

var travelled_distance = 0

func _physics_process(delta: float) -> void:
	var direction = Vector2.LEFT.rotated(rotation)
	global_position += direction * bullet_speed * delta
	
	travelled_distance += bullet_speed * delta
	if travelled_distance > bullet_range:
		queue_free()


func _on_body_entered(body):
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(bullet_damage)
