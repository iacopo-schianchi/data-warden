extends Node


var gameData = {
	"first_open" : Main.first_open,
	"high_score" : Main.high_score,
	"current_user" : Main.current_user,
	"player_name" : Main.player_name,
	"opened_practice" : Main.opened_practice,
	"fastest_training_lap" : Main.fastest_training_lap,
	"asked_review" : Main.asked_review,
	"previous_high_score" : Main.previous_high_score,
}


var saveGameFileName: String = "user://playerData.txt"


func _ready() -> void:
	self.loadData()


func editData() -> void:
	gameData.first_open = Main.first_open
	gameData.high_score = Main.high_score
	gameData.current_user = Main.current_user
	gameData.player_name = Main.player_name
	gameData.opened_practice = Main.opened_practice
	gameData.fastest_training_lap = Main.fastest_training_lap
	gameData.asked_review = Main.asked_review
	gameData.previous_high_score = Main.previous_high_score


func saveData() -> void:
	self.editData()
	
	var saveFile = File.new()
	saveFile.open(saveGameFileName, File.WRITE)
	saveFile.store_line(to_json(gameData))
	
	saveFile.close()


func loadData() -> void:
	
	var dataFile = File.new()
	
	if not dataFile.file_exists(saveGameFileName):
		return
	
	dataFile.open(saveGameFileName, File.READ)
	
	while dataFile.get_position() < dataFile.get_len():
		var nodeData = parse_json(dataFile.get_line())
		
		# Add after running game
		gameData.first_open = nodeData["first_open"]
		gameData.high_score = nodeData["high_score"]
		gameData.current_user = nodeData["current_user"]
		gameData.player_name = nodeData["player_name"]
		gameData.opened_practice = nodeData["opened_practice"]
		gameData.fastest_training_lap = nodeData["fastest_training_lap"]
		gameData.asked_review = nodeData["asked_review"]
		gameData.previous_high_score = nodeData["previous_high_score"]
		
	
	set_values()
	dataFile.close()


func set_values() -> void:
	Main.first_open = gameData.first_open
	Main.high_score = gameData.high_score
	Main.current_user = gameData.current_user
	Main.player_name = gameData.player_name
	Main.opened_practice = gameData.opened_practice
	Main.fastest_training_lap = gameData.fastest_training_lap
	Main.asked_review = gameData.asked_review
	Main.previous_high_score = gameData.previous_high_score
	#Main.first_open = true


func _notification(what):
	if what == MainLoop.NOTIFICATION_WM_QUIT_REQUEST:
		Main.score = 0
		self.saveData()
		get_tree().quit()
