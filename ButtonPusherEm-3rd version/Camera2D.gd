extends Camera2D

@export var camera := Camera2D.new()
@export var RANDOM_SHAKE_STRENGTH: float = 30.0
@export var SHAKE_DECAY_RATE: float = 3.0
@onready var camera1 = get_parent().get_node("Camera2D")
@onready var rand = RandomNumberGenerator.new()
@onready var Shake_Screen = false
var shake_strength: float = 0.0
var gp = camera.global_position
var pastdistance = 1000
var prev = 0
var k = Vector2(400.0, 400.0)

# Called when the node enters the scene tree for the first time.
func _ready():
	add_child(camera)
	camera.make_current()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5
	camera.limit_left = 112
	camera.limit_top = 96
	camera.limit_right = 1267
	camera.limit_bottom = 745
	camera.global_position = Vector2(577.0, 325.0)
	rand.randomize()
	apply_shake()
	prev = Distance_Calculator()

func Distance_Calculator():
	var Player = get_parent().get_node("Player")
	var Enemy = get_parent().get_node("Enemy")
	var x_p = Player.get_position()[0]
	var y_p = Player.get_position()[1]
	var x_e = Enemy.get_position()[0]
	var y_e = Enemy.get_position()[1]
	var e = (x_e-x_p)**2+(y_e-y_p)**2
	var distance = sqrt(e)
	return distance

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_pressed("Basic Attack"):
		Shake_Screen = true
	if shake_strength < 1:
		Shake_Screen = false
		shake_strength = 30
	if Shake_Screen:
		shake_strength = lerp(shake_strength, 0.0, SHAKE_DECAY_RATE * delta)
		camera.offset = get_random_offset()
	zoom_changer(delta)
	
func zoom_changer(delta):
	var Player = get_parent().get_node("Player")
	var Enemy = get_parent().get_node("Enemy")
	camera.global_position.x = (Enemy.get_position()[0]+Player.get_position()[0])/2 + 200
	var distance = Distance_Calculator()
	if distance > 500 and pastdistance != 1000 and pastdistance != 0: 
		pastdistance = 1000
	elif distance > 500 and pastdistance == 1000:
		camera.zoom = camera.zoom.lerp(Vector2(1,1), delta)
		camera.limit_top = lerp(camera.limit_top, 96, delta)
	if distance < 500 and distance > 400 and pastdistance != 500:
		pastdistance = 500
	elif distance < 500 and pastdistance == 500: 
		camera.zoom = camera.zoom.lerp(Vector2(1.2, 1.2), delta)
		camera.limit_top = lerp(camera.limit_top, int(96*1.2), delta)
	if distance < 400 and distance > 300 and pastdistance != 400: 
		pastdistance = 400
	elif distance < 400 and pastdistance == 400: 
		camera.zoom = camera.zoom.lerp(Vector2(1.4, 1.4), delta)
		camera.limit_top = lerp(camera.limit_top, int(96*1.4), delta)
	if distance < 300 and distance > 200 and pastdistance != 300:
		pastdistance = 300
	elif distance < 300 and pastdistance == 300: 
		camera.zoom = camera.zoom.lerp(Vector2(1.6, 1.6), delta)
		camera.limit_top = lerp(camera.limit_top, int(96*1.6), delta)
	if distance < 200 and pastdistance != 200:
		pastdistance = 200
	elif distance < 200 and pastdistance == 200: 
		camera.zoom = camera.zoom.lerp(Vector2(1.8, 1.8), delta)
		camera.limit_top = lerp(camera.limit_top, int(96*1.8), delta)
	movement(distance, delta)
	prev = distance

func movement(distance, delta):
	if Distance_Calculator() > 120:
		if round(prev/100) < round(distance/100):
			k = camera.global_position/1.2
		elif round(prev/100) >= round(distance/100):
			if Input.is_anything_pressed():
				k = camera.global_position*1.2
			else:
				k = Vector2(camera.global_position.x*1.2, k[1])
		camera.global_position = camera.global_position.lerp(k, delta)

func apply_shake() -> void:
	shake_strength = RANDOM_SHAKE_STRENGTH

func get_random_offset() -> Vector2:
	return Vector2(
		rand.randf_range(-shake_strength, shake_strength),
		rand.randf_range(-shake_strength, shake_strength)
	)

