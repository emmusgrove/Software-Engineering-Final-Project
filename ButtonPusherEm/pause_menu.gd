extends Control

@onready var main = $"../"
@onready var x = get_node("../").get_node("Settings")

func _ready():
	Messenger.connect("MENU", menu)
	hide()

func _on_resume_pressed():
	main.pauseMenu()
	Messenger.MENU_RESUME.emit()
	x.hide()
	

func menu():
	print("menu")


func _on_quit_pressed():
	get_tree().quit()


func _on_settings_pressed():
	x.show()
	get_tree().paused = false
