extends Node2D

# --- MODIFIED LINES START HERE ---
# Preload all scenes we want to spawn
var enemy_scene = preload("res://enemy.tscn")
var sanitizer_scene = preload("res://sanitizer.tscn")
var food_scene = preload("res://food.tscn")
var soap_scene = preload("res://soap.tscn")

# Create an array to hold the possible items to spawn
var spawn_options = [enemy_scene, enemy_scene, enemy_scene, sanitizer_scene, food_scene,soap_scene ]
# --- MODIFIED LINES END HERE ---

var screen_size

@onready var score_label = $CanvasLayer/ScoreLabel
var score = 0

func _ready():
  screen_size = get_viewport_rect().size

func _process(delta):
  score_label.text = "Score: " + str(score)

func _on_score_timer_timeout():
  score += 10

func _on_timer_timeout():
  # --- MODIFIED LINES START HERE ---
  # Pick a random scene from our array and create an instance of it
  var new_instance = spawn_options.pick_random().instantiate()
  # --- MODIFIED LINES END HERE ---
  
  var spawn_positions = [
	Vector2(randf_range(0, screen_size.x), 0),
	Vector2(randf_range(0, screen_size.x), screen_size.y),
	Vector2(0, randf_range(0, screen_size.y)),
	Vector2(screen_size.x, randf_range(0, screen_size.y))
  ]
  
  new_instance.global_position = spawn_positions.pick_random()
  add_child(new_instance)
