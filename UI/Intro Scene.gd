extends Control



func _on_VideoPlayer_finished():
	Main.intro_played = true
	get_tree().change_scene("res://UI/HomeScreen.tscn")
