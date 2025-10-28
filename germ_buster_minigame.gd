extends Node2D

# A signal to tell the main game if the player won
signal minigame_finished(player_won)

@onready var round_timer = $Timer
@onready var countdown_label = $Label
@onready var germ_container = $GermContainer

# Preload the germ we want to spawn
var tappable_germ_scene = preload("res://tappable_germ.tscn")
var germs_to_spawn = 15

func _ready():
	# Spawn the germs at random positions
	for i in range(germs_to_spawn):
		var germ = tappable_germ_scene.instantiate()
		germ_container.add_child(germ)
		germ.position = Vector2(randf_range(50, 1030), randf_range(100, 1820))
	
	# Start the game timer
	round_timer.start()

func _process(delta):
	# Update the countdown label every frame
	countdown_label.text = str(round(round_timer.time_left))

func _on_timer_timeout():
	# The round is over, check if any germs are left
	var germs_left = germ_container.get_child_count()
	
	if germs_left == 0:
		# Player won!
		minigame_finished.emit(true)
	else:
		# Player lost
		minigame_finished.emit(false)
	
	# Clean up and remove the mini-game scene safely
	call_deferred("queue_free")
