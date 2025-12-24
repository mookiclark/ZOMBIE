extends CanvasLayer


enum Mode { NONE, PAUSE, GAME_OVER }
var current_mode: Mode = Mode.NONE


# Using % allows you to move the button in the scene tree 
# without breaking the code (Scene Unique Nodes)
@onready var control_container: Control = $Control
@onready var title_label: Label = $Control/CenterContainer/VBoxContainer/TitleLabel
@onready var retry_button: Button = $Control/CenterContainer/VBoxContainer/RestartButton 

func _ready() -> void:
	# 1. Ensure the UI can run even when the game tree is paused
	process_mode = Node.PROCESS_MODE_ALWAYS 
	# 2. Connect the signal
	retry_button.pressed.connect(_on_restart_button_pressed)

func _on_restart_button_pressed() -> void:
	print("Restarting game...")
	# 1. Unpause before reloading
	get_tree().paused = false
	# 2. Reload the scene
	get_tree().change_scene_to_file("res://scenes/game.tscn")


# CONTROLS
func _unhandled_input(event):
	if event.is_action_pressed("pause"):
		print("Pause pressed")
		toggle_pause()


func toggle_pause():
	# If game over screen is visible, don't allow pause toggle
	if current_mode == Mode.GAME_OVER:
		return

	var paused := not get_tree().paused
	get_tree().paused = paused

	if paused:
		show_pause()
	else:
		exit_pause()


func exit_pause():
	if current_mode == Mode.PAUSE:
		current_mode = Mode.NONE
		hide()


func show_pause():
	current_mode = Mode.PAUSE
	show()

	title_label.text = "PAUSED"
	control_container.visible = true
	retry_button.visible = false


func show_game_over():
	current_mode = Mode.GAME_OVER
	show()

	title_label.text = "GAME OVER!"
	control_container.visible = true
	retry_button.visible = true


func _on_resume_pressed():
	get_tree().paused = false
	exit_pause()
