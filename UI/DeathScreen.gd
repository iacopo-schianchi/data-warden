extends Control

func _ready():
	Main.connect("ask_review", self, "ask_review")
	Main.connect("player_died", self, "on_player_died")


func ask_review():
	$CanvasLayer/VBoxContainer.visible = false
	$CanvasLayer/VBoxContainer2.visible = true


func on_player_died():
	get_parent().get_node("HUD/CanvasLayer").visible = false
	get_parent().get_node("HUD").visible = false
	get_parent().get_parent().get_node("CanvasLayer/Control/ColorRect").material.set_shader_param("aberration", 0.01)
	get_tree().paused = true
	self.visible = true
	$CanvasLayer.visible = true
	
	var score_text = get_score_text(Main.score)
	
	$ScoreLabel.text = "You saved %s of data" % score_text
	
	if Main.score == Main.high_score:
		$HighScoreLabel.text = "%s" % "New high score: " + score_text + "!"
		
		var scoreId = yield(SilentWolf.Scores.persist_score(Main.player_name, Main.high_score), "sw_score_posted")
		Main.score_id = scoreId
	else:
		$HighScoreLabel.text = "%s" % "High score: " + get_score_text(Main.high_score)
		


func get_score_text(score):
	var score_text = ""
	
	if score < 1000:
		score_text = str(score) + " kilobytes"
	elif score < 1000000:
		score_text = str(round(score/100)/10) + " megabytes"
	elif score < 1000000000:
		score_text = str(round(score/100000)/10) + " gigabytes"
	elif score < 1000000000000:
		score_text = str(round(score/100000000)/10) + " terabytes"
	else:
		score_text = str(round(score/100000000000)/10) + " petabytes"
	
	return score_text


func _on_PlayAgainButton_button_up():
	AudioPlayer.play_sound()
	get_parent().get_node("HUD").visible = true
	get_parent().get_node("HUD/CanvasLayer").visible = true
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_HomeButton_button_up():
	AudioPlayer.play_sound()
	get_tree().change_scene("res://UI/HomeScreen.tscn")


func _on_ReviewButton_button_up():
	OS.shell_open("https://play.google.com/store/apps/details?id=com.kubaapps.datawarden")
	$CanvasLayer/VBoxContainer.visible = true
	$CanvasLayer/VBoxContainer2.visible = false



func _on_NoReviewButton_button_up():
	$CanvasLayer/VBoxContainer.visible = true
	$CanvasLayer/VBoxContainer2.visible = false
