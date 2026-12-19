extends Node2D


func _ready():
	Main.in_lap = false
	if !Main.opened_practice:
		Main.current_message_index = 6
		Main.emit_signal("send_message")
		Main.opened_practice = true
		SaveData.saveData()
