extends Node2D

# Preload the mini-game scene so we can start it
var minigame_scene = preload("res://germ_buster_minigame.tscn")

# Get references to other nodes we need to control
@onready var lives_container = get_tree().get_root().find_child("LivesContainer", true, false)
@onready var sanitizer_timer = $SanitizerTimer
@onready var player_sprite = $Area2D/Sprite2D

# --- Player Variables ---
var lives = 3
var is_shielded = false # This is true when the sanitizer shield is active

# --- Core Engine Functions ---

func _process(delta):
	# Make the player follow the mouse/touch position every frame
	global_position = get_global_mouse_position()

# --- Signal Handling Functions ---

# This function handles all collisions for the player
func _on_area_2d_area_entered(area):
	# If we hit a bacterium...
	if area.is_in_group("enemies"):
		if not is_shielded:
			lives -= 1
			update_lives_display()
		
		area.call_deferred("queue_free") # Safely delete the bacterium
		
		if lives <= 0:
			get_tree().reload_current_scene()
			
	# If we hit a sanitizer (shield power-up)...
	elif area.is_in_group("sanitizers"):
		area.call_deferred("queue_free")
		is_shielded = true
		player_sprite.modulate = Color.CYAN
		sanitizer_timer.start(5)
		
	# If we hit food (apple)...
	elif area.is_in_group("food"):
		area.call_deferred("queue_free")
		lives = min(lives + 1, 3)
		update_lives_display()
			
	# If we hit the soap to start the mini-game...
	elif area.is_in_group("minigame_trigger"):
		area.call_deferred("queue_free")
		start_minigame()

# This runs when the SanitizerTimer (shield timer) finishes
func _on_sanitizer_timer_timeout():
	is_shielded = false
	player_sprite.modulate = Color.WHITE

# --- Helper Functions ---

# This function updates the heart icons on the screen
func update_lives_display():
	var hearts = lives_container.get_children()
	for i in range(hearts.size()):
		hearts[i].visible = false
	for i in range(lives):
		if i < hearts.size():
			hearts[i].visible = true

# This function starts the mini-game
func start_minigame():
	get_tree().paused = true
	var game = minigame_scene.instantiate()
	get_tree().get_root().add_child(game)
	game.minigame_finished.connect(on_minigame_finished)

# This function runs when the mini-game is over
func on_minigame_finished(player_won):
	get_tree().paused = false
	if player_won:
		lives = min(lives + 1, 3)
		update_lives_display()
