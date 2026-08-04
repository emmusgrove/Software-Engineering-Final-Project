extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func Distance_Calculator():
	var Player = get_parent().get_node("Player")
	var Enemy = get_parent().get_node("Enemy")
	if Player.is_on_floor() and Enemy.is_on_floor():
		var x_p = Player.get_position()[0]
		var y_p = Player.get_position()[1]
		var x_e = Enemy.get_position()[0]
		var y_e = Enemy.get_position()[1]
		var e = (x_e-x_p)**2+(y_e-y_p)**2
		var distance = sqrt(e)
		return distance

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var distance = Distance_Calculator()
	
	
