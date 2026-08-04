extends "res://PlayerCharacter1.gd"
#
#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0
var health = 100.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
#var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	$AnimatedSprite2DP2.set_speed_scale(0.1)
	#$ProgressBar.value = health
	
func _physics_process(delta):
	# Add the gravity.
	$AnimatedSprite2DP2.play()
	#$ProgressBar.value = health
	if not is_on_floor():
		velocity.y += gravity * delta
	move_and_slide()
