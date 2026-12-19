extends Control

var name_valid = false


func _ready():
	if Main.first_open:
		$CanvasLayer/VBoxContainer/PracticeButton.disabled = true
	else:
		$CanvasLayer/VBoxContainer/PracticeButton.disabled = false
	
	if Main.player_name == "" and not Main.intro_played:
		get_tree().change_scene("res://UI/Intro Scene.tscn")
	else:
		get_tree().paused = false
		AudioPlayer.play_music()
		$CanvasLayer/NameInputLayer.visible = Main.player_name == ""


func _on_PlayButton_button_up():
	AudioPlayer.stop_music()
	AudioPlayer.play_sound()
	
	if Main.first_open:
		get_tree().change_scene("res://World/TutorialZone.tscn")
	else:
		get_tree().change_scene("res://World/World.tscn")


func _on_LeaderboardButton_button_up():
	AudioPlayer.play_sound()
	get_tree().change_scene("res://addons/silent_wolf/Scores/Leaderboard.tscn")


func _on_CreditsButton_button_up():
	AudioPlayer.play_sound()
	get_tree().change_scene("res://UI/Credits.tscn")


func _on_ConfirmNameButton_button_up():
	$CanvasLayer/NameInputLayer/NameControl/Label4.visible = true
	AudioPlayer.play_sound()
	var player_name_text = $CanvasLayer/NameInputLayer/NameControl/NameInput.text.strip_edges()
	var top_player_score = yield(SilentWolf.Scores.get_top_score_by_player(player_name_text), "sw_top_player_score_received")
	var exists = !top_player_score.empty()
	print("Exists: " + str(exists))
	
	$CanvasLayer/NameInputLayer/NameControl/Label4.visible = false
	
	$CanvasLayer/NameInputLayer/NameControl/Label3.visible = exists
	
	if !exists:
		Main.player_name = player_name_text
		
		var scoreId = yield(SilentWolf.Scores.persist_score(Main.player_name, 0), "sw_score_posted")
		Main.score_id = scoreId
		
		SaveData.saveData()
		$CanvasLayer/NameInputLayer.visible = false


func _on_NameInput_text_changed(new_text):
	new_text = new_text.strip_edges()
	print("'" + new_text + "'")
	var valid = len(new_text.replace(" ", "")) > 0
	
	if $CanvasLayer/NameInputLayer/NameControl/Label3.visible:
		$CanvasLayer/NameInputLayer/NameControl/Label3.visible = false
	
	name_valid = valid
	$CanvasLayer/NameInputLayer/NameControl/ConfirmNameButton.visible = valid


func _on_PracticeButton_button_up():
	AudioPlayer.stop_music()
	AudioPlayer.play_sound()
	get_tree().change_scene("res://World/TrainingArena.tscn")
