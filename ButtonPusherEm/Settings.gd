extends Control

@onready var window = get_window()
@onready var input_scene = preload("res://input_button.tscn")
@onready var ActionList = $"Popup/ScrollContainer/Action Keys"
@onready var pause_menu = get_node("../").get_node("PauseMenu")

func _ready():
	hide()
	$Popup.hide()
	# Connect the buttons pressed signal:
	var keys = ActionList.get_children()
	var arr = InputMap.get_actions()
	var a = arr.filter(_action_tester)
	var p = []
	for i in range(a.size()):
		ActionList.add_child(MarginContainer.new())
		ActionList.get_child(-1).name = a[i]
		ActionList.get_child(-1).add_child(Panel.new())
		ActionList.get_child(-1).add_child(HBoxContainer.new())
		ActionList.get_child(-1).get_child(-1).add_child(Label.new())
		ActionList.get_child(-1).get_child(-1).get_child(-1).name = "Action"
		ActionList.get_child(-1).get_child(-1).get_child(-1).text = a[i].capitalize()
		ActionList.get_child(-1).get_child(-1).add_child(Control.new())
		ActionList.get_child(-1).get_child(-1).get_child(-1).custom_minimum_size = Vector2(250, 40)
		ActionList.get_child(-1).get_child(-1).add_child(Label.new())
		ActionList.get_child(-1).get_child(-1).get_child(-1).name = "Input"
		var st = ""
		var item = InputMap.action_get_events(a[i])
		for k in range(item.size()): 
			st += item[k].as_text()
			if k != item.size()-1:
				st += " and "
		ActionList.get_child(-1).get_child(-1).get_child(-1).text = st
		p.append(a[i])

func _process(delta):
	if is_visible():
		pause_menu.hide()
	
func _action_tester(action):
	var regex = RegEx.new()
	regex.compile("ui")
	if regex.search(str(action)):
		return false
	else:
		return true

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


func _on_close_pressed():
	$Popup.hide()
	hide()
	pause_menu.show()
