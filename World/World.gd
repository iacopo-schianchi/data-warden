extends Node2D


func _ready():
	Main.score = 0
	if Main.first_open:
		Main.first_open = false
		SaveData.saveData()
