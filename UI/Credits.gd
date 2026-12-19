extends Control


func _on_HomeButton_button_up():
	AudioPlayer.play_sound()
	get_tree().change_scene("res://UI/HomeScreen.tscn")
