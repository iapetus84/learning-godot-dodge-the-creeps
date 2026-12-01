extends RigidBody2D

# Chose random type of the mob
func _ready():
	var mob_names = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = mob_names.pick_random()
	$AnimatedSprite2D.play()

# Free/delete the mob when it exits the screen
func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
