extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var speed = 400 

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var canMove = true

func _input(event):
	pass

func _physics_process(delta):
	var velocity = Vector2.ZERO #The player's movement vector.
	var sprite_position = global_position
	if canMove: 
		if Input.is_action_pressed("right") and global_position.y == -2:
			velocity.x += 1
		if Input.is_action_pressed("left") and global_position.y == -2:
			velocity.x -= 1
		if Input.is_action_pressed("Single Jump"):
			global_position.y = -92
		if Input.is_action_pressed("Double Jump"):
			global_position.y = -272
		if velocity.length() > 0:
			velocity = velocity.normalized() * speed
			$AnimatedSprite2D.play()
		else:
			$AnimatedSprite2D.stop()
		var sp = round(velocity.x * delta)
		var right_side = sprite_position.x + sp
		if right_side <= 1000 and right_side > -100:	
			sprite_position.x += sp
			global_position.x = sprite_position.x 
		if global_position.y != -2 and (Input.is_action_just_released("Single Jump") or Input.is_action_just_released("Double Jump")):
			await get_tree().create_timer(0.2).timeout
			canMove = false
			await get_tree().create_timer(0.5).timeout
			canMove = true
			global_position.y = -2
	if not canMove:
		if global_position.y == -2:
			canMove = true
		
	
		
