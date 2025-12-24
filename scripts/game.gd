extends Node2D


## Let mobs spawn?
@export var spawn_mobs: bool = true
## Maximum number of mobs allowed in-game at the same time.
## As they die more will spawn.
@export var max_mobs_count: int = 200

## This was already here. I don't think its doing anything.
@export var world_min := Vector2(-2000, -2000)
## This was already here. I don't think its doing anything.
@export var world_max := Vector2(2000, 2000)

## What loot scene to instantiate.
## Can replace with different loot types.
@export var loot_scene: PackedScene
## The Game Over UI Display, doubles as pause screen.
@onready var game_over_ui: CanvasLayer = $GameOverUI
## This is where the mobs randomly spawn on I think
@onready var path_follow_2d: PathFollow2D = $Path2D/PathFollow2D
## The Player node
@onready var player: CharacterBody2D = $Player
## The container to instantiate loot scenes into.
## Better then adding directly to the Game scene
@onready var loot_container = $LootContainer


func _ready():
	game_over_ui.visible = false
	game_rules.max_mobs_count = max_mobs_count
	print("Max mobs count: ", game_rules.max_mobs_count)
	#player.pause_requested.connect(_on_player_pause_requested)


func spawn_mob():
	# Option to turn off enemie spawning
	var new_mob = preload("res://scenes/mob.tscn").instantiate()
	path_follow_2d.progress_ratio = randf()
	new_mob.global_position = path_follow_2d.global_position
	add_child(new_mob)
	new_mob.add_to_group("mobs")
	var mobs_count: int = get_tree().get_nodes_in_group("mobs").size()
	await get_tree().process_frame
	player.update_mobs_count_display(mobs_count)
	
	# --- connect signals to handler functions ---
	new_mob.mob_killed.connect(player._on_enemy_killed)
	new_mob.mob_died.connect(_on_mob_died)


func spawn_mobtank():
	# Option to turn off enemie spawning
	var new_mob = preload("res://scenes/mob_tank.tscn").instantiate()
	path_follow_2d.progress_ratio = randf()
	new_mob.global_position = path_follow_2d.global_position
	add_child(new_mob)
	new_mob.add_to_group("mobs")
	var mobs_count: int = get_tree().get_nodes_in_group("mobs").size()
	await get_tree().process_frame
	player.update_mobs_count_display(mobs_count)
	
	# --- connect signals to handler functions ---
	new_mob.mob_killed.connect(player._on_enemy_killed)
	new_mob.mob_died.connect(_on_mob_died)


func _on_timer_timeout() -> void:
	# Prevent mobs spawning
	if not spawn_mobs:
		return
	var remaining = get_tree().get_nodes_in_group("mobs").size()
	
	
	# Don't spawn mobs when limit is reached
	if remaining >= game_rules.max_mobs_count:
		return
		
	spawn_mob()
	spawn_mobtank()


func _on_player_health_depleted() -> void:
	#game_over_ui.visible = true
	get_tree().paused = true
	player.get_node("PlayerHUD").visible = false
	game_over_ui.show_game_over()


func _on_button_pressed() -> void:
	get_tree().paused = false  # Unpause before reloading
	# Reload the scene
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_mob_died(pos: Vector2):
	if loot_scene == null:
		return

	call_deferred("_spawn_loot", pos)


func _spawn_loot(pos: Vector2):
	var loot = loot_scene.instantiate()
	loot_container.add_child(loot)
	loot.global_position = pos
	loot.loot_picked_up.connect(player.add_current_essence)
