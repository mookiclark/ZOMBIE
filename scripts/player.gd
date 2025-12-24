extends CharacterBody2D


# ==== Signals ====
signal health_depleted

# ==== Export Variables ====
@export_group("Player Stats")
## The maximum health of the player
@export var max_health: float = 100.0
## The current health of the player
@export var current_health: float = max_health
## The rate at which the unit takes damage
@export var damage_rate: float = 100.0 # NOTE: damage rate
## The rate at which health regeration can happen
@export var regen_rate: float = 25.0 # health per second
## Normal movement speed (gets multiplied when running)
@export var base_speed: int = 400

@export_group("Weapon Options")
## Can player manually shoot?
@export var manual_shooting: bool = false
@export var special_action: SPECIAL_ACTION = SPECIAL_ACTION.NONE

@export_group("Player Animation Visuals")
## Color used to flash player when taking damage
@export var take_damage_color: Color =  Color(0.89, 0.214, 0.405, 1.0)
## How long to hold the shoot pose when shooting
@export var shoot_pose_time: float= 0.3  # seconds
## How long the hit-flash should last for
@export var hit_flash_time: float = 0.1


# ==== Node Reference ====
@onready var animated_sprite = $AnimatedSprite2D
#@onready var sprite: Sprite2D = $Sprite2D
@onready var gun = $Gun
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var hurt_box: Area2D = $Hurtbox
@onready var magnet_area: Area2D = $MagnetArea


# --- Display Nodes ---
@onready var selected_action_display: Label = $PlayerHUD/Control/VBoxContainer/SelectedActionDisplay
@onready var kill_count_display: Label = $PlayerHUD/Control/VBoxContainer/KillCountDisplay
@onready var mobs_count_display: Label = $PlayerHUD/Control/VBoxContainer/MobsCountDisplay
@onready var essence_count_display: Label = $PlayerHUD/Control/VBoxContainer/EssenceCountDisplay


enum SPECIAL_ACTION {
	## No special action
	NONE,
	## Gradually regenerates health while active
	REGENERATE,
	## Immune from damage while active
	IMMUNE,
	## Fully heal health
	FULL_HEALTH
}


# ==== State Variables ====
var health_bar_offset_x: float
var health_bar_offset_y: float
var is_flashing: bool = false
var current_essence: int = 0
## Used to prevent special actions triggering too many times
var space_was_down: bool = false
var is_immune: bool = false
var is_running: bool = false
var current_speed: float = base_speed
var kill_count: int = 0

# --- Coded timers for shooting & damage ---
# These don't set the timer, they are used to count the timer
var hit_flash_timer: float = 0.0
var shoot_pose_timer: float = 0.0


func _ready():
	var tex: Texture2D = animated_sprite.sprite_frames.get_frame_texture(animated_sprite.animation, 0)
	health_bar_offset_x = tex.get_size().x / 2
	health_bar_offset_y = tex.get_size().y / 2 + 10
	# player group used by essence_pickup.gd
	add_to_group("player")
	if manual_shooting:
		gun.auto_shooting = false
	
	update_kill_count_display(0)
	update_selected_action_display(get_special_action_name(special_action))
	update_mobs_count_display(0) # initialize mobs count display
	update_essence_count_display(0)
	
	# Connect Signals
	gun.fired.connect(_on_gun_fired)
	
	# Disconnect unnused animation signal handler
	#animated_sprite.animation_finished.connect(_on_animation_finished)


# !!! Causing problems - replaced with modulate
#func _on_animation_finished() -> void:
	#if animated_sprite.animation == "shoot":
		#animated_sprite.play("idle")


func _on_gun_fired() -> void:
	shoot_pose_timer = shoot_pose_time
	animated_sprite.frame = 1 # shoot frame


func _physics_process(delta):
	# These controls setup in the input map?
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	# Apply speed multiplier
	if is_running:
		current_speed = base_speed * 1.5
	else:
		current_speed = base_speed
	
	velocity = direction * current_speed
	move_and_slide()
	
	# We face movement direction if:
	# 1. We are running (Shift held)
	# 2. OR there are no enemies in range
	if is_running or gun.enemies_in_range.size() == 0:
		if direction != Vector2.ZERO:
			$AnimatedSprite2D.rotation = direction.angle()
			#$AnimatedSprite2D.rotation = direction.angle() + deg_to_rad(90)

	# --- Position health bar ---
	progress_bar.position = position + Vector2(-health_bar_offset_x, -health_bar_offset_y)

	# --- Damage ---
	var overlapping_mobs = hurt_box.get_overlapping_bodies()
	var number_of_overlapping_mobs = overlapping_mobs.size()

	if number_of_overlapping_mobs > 0 and not is_immune:
		current_health -= damage_rate * number_of_overlapping_mobs * delta
		progress_bar.value = current_health

		# Start hit flash
		hit_flash_timer = hit_flash_time

		if current_health <= 0.0:
			health_depleted.emit()

	# --- Handle specials ---
	handle_specials(delta)

	# --- Shoot pose timer ---
	if shoot_pose_timer > 0.0:
		shoot_pose_timer -= delta
		animated_sprite.frame = 1 # shoot frame
	else:
		animated_sprite.frame = 0 # idle frame

	# --- Hit flash timer ---
	if hit_flash_timer > 0.0:
		hit_flash_timer -= delta
		animated_sprite.modulate = take_damage_color
	else:
		animated_sprite.modulate = Color(1, 1, 1) # normal color


# ---------------------------------
# --- Additional Player Controls ----
# ---------------------------------

# These controls can alternatively be setup in:
# Project > Project Settings > Input Map
func _unhandled_input(event: InputEvent) -> void:
	#if event.is_action_pressed("pause"):
		#emit_signal("pause_requested")
		#get_viewport().set_input_as_handled()
		
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if manual_shooting:
				gun.shoot()
			
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_T:
			gun.toggle_auto_mode()
		if event.keycode == KEY_1:
			special_action = SPECIAL_ACTION.NONE
		if event.keycode == KEY_2:
			special_action = SPECIAL_ACTION.REGENERATE
		if event.keycode == KEY_3:
			special_action = SPECIAL_ACTION.IMMUNE
		if event.keycode == KEY_4:
			special_action = SPECIAL_ACTION.FULL_HEALTH
		update_selected_action_display(get_special_action_name(special_action))


func recover_health(amount: float):
	current_health += amount
	
	# Prevent health going higher than max
	if current_health > max_health:
		current_health = max_health


func recover_full_health():
	current_health = max_health

#func recovery_flash():
	#var original = animated_sprite.modulate
	#animated_sprite.modulate = Color(0.214, 0.89, 0.879, 1.0) # reddish flash
	#await get_tree().create_timer(0.2).timeout
	#animated_sprite.modulate = original


## Some actions work by holding down a key.
## So this function must run every frame.
func handle_specials(delta: float) -> void:
	# Check the state of the Shift key
	var shift_down: bool = Input.is_key_pressed(KEY_SHIFT)

	# Use the variable defined at the top of your Player script
	is_running = shift_down 
	
	var space_down: bool = Input.is_key_pressed(KEY_SPACE)

	# Reset hold-based effects each frame
	is_immune = false

	# --- One-shot abilities (on press) ---
	if space_down and not space_was_down:
		if special_action == SPECIAL_ACTION.FULL_HEALTH:
			recover_full_health()

	# --- Hold abilities ---
	if space_down:
		match special_action:
			SPECIAL_ACTION.REGENERATE:
				regenerate(delta)

			SPECIAL_ACTION.IMMUNE:
				is_immune = true

	space_was_down = space_down


func regenerate(delta: float) -> void:
	if current_health >= max_health:
		return

	current_health += regen_rate * delta
	current_health = min(current_health, max_health)
	progress_bar.value = current_health


func _on_enemy_killed():
	kill_count += 1
	update_kill_count_display(kill_count)
	await get_tree().process_frame # Wait for one frame to make sure mob was removed
	var remaining = get_tree().get_nodes_in_group("mobs").size()
	update_mobs_count_display(remaining)


## Helper function.
## Get the string name for the enum SPECIAL_ACTION enum
func get_special_action_name(action: SPECIAL_ACTION) -> String:
	match action:
		SPECIAL_ACTION.NONE: return "None"
		SPECIAL_ACTION.REGENERATE: return "regen"
		SPECIAL_ACTION.IMMUNE: return "immune"
		SPECIAL_ACTION.FULL_HEALTH: return "full health"
		_: return "unknown"


## Add to the players current essence count
func add_current_essence(amount: int) -> void:
	current_essence = current_essence + amount
	update_essence_count_display(current_essence)

func spend_essence(amount: int) -> void:
	current_essence = current_essence - amount
	# don't let essence go into negative
	if current_essence < 0:
		current_essence = 0
	update_essence_count_display(current_essence)

func reset_essence() -> void:
	current_essence = 0
	update_essence_count_display(current_essence)


# ---- Display Update Functions ----

func update_essence_count_display(new_total: int) -> void:
	essence_count_display.text = "Essence: " + str(new_total)

func update_mobs_count_display(mobs_count: int) -> void:
	mobs_count_display.text = "Zombies: " + str(mobs_count)

func update_kill_count_display(new_count: int) -> void:
	kill_count_display.text = "Kills: " + str(new_count)
	
func update_selected_action_display(selected_action: String) -> void:
	selected_action_display.text = "Special: " + selected_action
