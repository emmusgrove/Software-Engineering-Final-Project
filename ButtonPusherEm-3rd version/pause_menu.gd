extends Control

@onready var main = $"../"

func _ready():
	Messenger.connect("MENU", menu)

func _on_resume_pressed():
	main.pauseMenu()
	Messenger.MENU_RESUME.emit()
	

func menu():
	print("menu")


func _on_quit_pressed():
	get_tree().quit()
