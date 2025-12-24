extends Node

func _ready():
	print("Unused File?")
	
#
## Round tracking
#var round = 1
#var enemies_alive = 0
#var enemies_to_spawn = 5  # starting number of enemies
#
## Reference to the enemy scene
#@export var enemy_scene: PackedScene
#
## Play area boundaries
#@export var play_area_min: Vector2
#@export var play_area_max: Vector2

#func start_round():
	#print("Starting round ", round)
	#for i in range(enemies_to_spawn):
		#spawn_enemy()
#
#func spawn_enemy():
	#if enemy_scene == null:
		#push_error("Enemy scene not assigned!")
		#return
#
	#var enemy = enemy_scene.instantiate()
	#
	# Random position inside play area
#	var spawn_position = Vector2(
		#rand_range(play_area_min.-1472, play_area_max.1445),
		#rand_range(play_area_min.-1472, play_area_max.1445)
	#enemy.global_position = spawn_position

	#add_child(enemy)
	#enemies_alive += 1

#func die():
#	queue_free()
#	get_node("/root/GameManager").enemies_alive -= 1

#func _process(delta):
#	if enemies_alive <= 0:
#		round += 1
#		enemies_to_spawn += 2  # increase difficulty per round
#		start_round()
