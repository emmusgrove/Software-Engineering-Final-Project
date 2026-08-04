extends Label


# Called when the node enters the scene tree for the first time.
func _ready():
	var a = InputMap.action_get_events("left")
	text = a[0].as_text() + ", " + a[1].as_text()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
