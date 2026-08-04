extends Control

func _ready():
	Messenger.connect("MENU", menu)
	
func menu():
	print("menu")

func _on_versus_pressed():
	Messenger.MENU_VERSUS.emit()
	print("emitted 1")

func _on_practice_pressed():
	Messenger.MENU_PRACTICE.emit()
	print("emitted 2")

func _on_settings_pressed():
	Messenger.MENU_SETTINGS.emit()
	print("emitted 3")


func _on_exit_pressed():
	get_tree().quit()
	Messenger.MENU_EXIT.emit()
	print("emitted 4")

