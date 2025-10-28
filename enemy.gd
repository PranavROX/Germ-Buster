extends Area2D

var speed = 150  # How fast the enemy moves in pixels/sec
var direction = Vector2.ZERO # The direction it will move in

func _ready():
  # We calculate the direction once, when the enemy is created.
  # This makes it move towards the center of a 1152x648 screen.
  var target_position = Vector2(576, 324) 
  direction = (target_position - global_position).normalized()

func _process(delta):
  # Move in the calculated direction every frame
  global_position += direction * speed * delta
