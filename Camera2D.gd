extends Camera2D

@export var camera := Camera2D.new()
var gp = camera.global_position
var pastdistance = 0 

# Called when the node enters the scene tree for the first time.
func _ready():
	add_child(camera)
	camera.make_current()
	camera.set_owner(get_scene())
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5
	camera.limit_left = 112
	camera.limit_top = 96
	camera.limit_right = 1267
	camera.limit_bottom = 745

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
	var Player = get_parent().get_node("Player")
	camera.global_position.x = Player.get_position()[0] + 200
	var distance = Distance_Calculator()
	if distance > 500 and pastdistance != 1000 and pastdistance != 0: 
		camera.zoom = Vector2(1, 1)
		camera.limit_top = 96
		pastdistance = 1000
		camera.global_position /= 1.2
	if distance < 500 and distance > 400 and pastdistance != 500:
		camera.zoom = Vector2(1.2, 1.2)
		camera.limit_top = 96 * 1.2
		pastdistance = 500
		if camera.global_position.y == 0:
			var x_cord = camera.global_position.x * 1.2
			camera.global_position = Vector2(x_cord, x_cord)
		else: 
			camera.global_position *= 1.2
	if distance < 400 and distance > 300 and pastdistance != 400: 
		pastdistance = 400
		camera.zoom = Vector2(1.4, 1.4)
		camera.limit_top = 96 * 1.4
		if camera.global_position.y == 0:
			var x_cord = camera.global_position.x * 1.2
			camera.global_position = Vector2(x_cord, x_cord)
		else: 
			camera.global_position *= 1.2
	if distance < 300 and distance > 200 and pastdistance != 300:
		pastdistance = 300
		camera.zoom = Vector2(1.6, 1.6)
		camera.limit_top = 96 * 1.6
		if camera.global_position.y == 0:
			var x_cord = camera.global_position.x * 1.2
			camera.global_position = Vector2(x_cord, x_cord)
		else: 
			camera.global_position *= 1.2
	if distance < 200 and pastdistance != 200:
		pastdistance = 200
		camera.zoom = Vector2(1.8, 1.8)
		camera.limit_top = 96 * 1.8
		if camera.global_position.y == 0:
			var x_cord = camera.global_position.x * 1.2
			camera.global_position = Vector2(x_cord, x_cord)
		else: 
			camera.global_position *= 1.2

