extends Control

@onready var window = get_window()
@onready var input_scene = preload("res://input_button.tscn")
@onready var ActionList = $"Popup/ScrollContainer/Action Keys"
signal button_pressed
var is_remapping = false
var action_to_remap = null
var remapping_button = null

func _ready():
	$Popup.hide()
	_create_action_list()
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_resolutions_item_selected(index):
	var current_selected = index
	if current_selected == 0:
		window.size = Vector2(1024, 546)
	if current_selected == 1:
		window.size = Vector2(1280, 720)
	if current_selected == 2:
		window.size = Vector2(1600, 900)
	if current_selected == 3:
		window.size = Vector2(1920, 1080)

func _on_mode_item_selected(index):
	var current_selected = index
	if current_selected == 0:
		window.mode = Window.MODE_WINDOWED
	if current_selected == 1:
		window.mode = Window.MODE_MINIMIZED
	if current_selected == 2:
		window.mode = Window.MODE_MAXIMIZED
	if current_selected == 3:
		window.mode = Window.MODE_FULLSCREEN
	if current_selected == 4:
		window.mode = Window.MODE_EXCLUSIVE_FULLSCREEN

func _on_borderless_toggled(toggled_on):
	var current_selected = toggled_on
	if current_selected:
		window.borderless = true
	if !current_selected: 
		window.borderless = false

func _on_key_pressed():
	$Popup.show()

func _create_action_list():
	InputMap.load_from_project_settings()
	for item in ActionList.get_children():
		item.queue_free()
	for action in InputMap.get_actions():
		var string = action
		if !string.contains("ui"):
			var button = input_scene.instantiate()
			var actionlabel = button.find_child("Action")
			var inputlabel = button.find_child("Input")
			
			actionlabel.text = action
			
			var events = InputMap.action_get_events(action)
			if events.size() > 0:
				inputlabel.text = events[0].as_text()
			else: 
				inputlabel.text = ""
			
			ActionList.add_child(button)
			button.pressed.connect(_on_input_button_pressed.bind(button, action))

func _on_input_button_pressed(button, action):
	print("done")
	if !is_remapping:
		is_remapping = true
		action_to_remap = action
		remapping_button = button
		button.find_child("Input").text = "Press key to bind..."
		
func _update_action_list(button, event):
	button.find_child("Input").text = event.as_text()

func _input(event):
	if is_remapping:
		print(event)
		if (event is InputEventKey || (event is InputEventMouseButton && event.pressed)):
			print("lol")
			InputMap.action_erase_events(action_to_remap)
			InputMap.action_add_event(action_to_remap, event)
			_update_action_list(remapping_button, event)
			is_remapping = false
			action_to_remap = null
			remapping_button = null
