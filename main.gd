extends Node

@export var mob_scene: PackedScene
var score

func _ready():
	pass

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()

func new_game():
	score = 0
	$Player.start($StartingPosition.position)
	$StartTimer.start()

func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()

func _on_score_timer_timeout():
	score += 1

func _on_mob_timer_timeout():
	
	# Create a mob instance
	var mob = mob_scene.instantiate() # create a Mob instance
	
	# Pick a random location on the mob's path for spawning at
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	# Set the random location as the mob's location
	mob.position = mob_spawn_location.position
	
	# Change the factor to redirect mob towards screen center (90 degrees)
	var direction = mob_spawn_location.rotation + PI / 2
	
	# Add randomness to direction and assign to the mob
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	
	# Pick a random velocity and assign it to the mob
	var velocity = Vector2(randf_range(150.0,250.0),0.0)
	mob.linear_velocity = velocity.rotated(direction)
	
	# Spawn the mob
	add_child(mob)
