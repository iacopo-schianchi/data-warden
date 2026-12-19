extends Control

export var tutorial = true


func _ready():
	var viewport = get_viewport()
	viewport.connect("size_changed", self, "set_button_sizes")
	set_button_sizes()
	
	$Label.text = "Data saved: %s" % "0 kB"
	
	$UserLabel.text = "user_%s" % Main.current_user


func _process(_delta):
	var score_text = ""
	
	if Main.score < 1000:
		score_text = str(Main.score) + " kB"
	elif Main.score < 1000000:
		score_text = str(round(Main.score/100)/10) + " MB"
	elif Main.score < 1000000000:
		score_text = str(round(Main.score/100000)/10) + " GB"
	elif Main.score < 1000000000000:
		score_text = str(round(Main.score/100000000)/10) + " TB"
	else:
		score_text = str(round(Main.score/100000000000)/10) + " PB"
	
	
	$Label.text = "Data saved: %s" % score_text


func set_button_sizes():
	var button_size = Vector2(get_viewport_rect().size.x/2, get_viewport_rect().size.y)
	
	$TurnRightButton.shape.extents = Vector2(button_size.x/2, button_size.y/2)
	$TurnRightButton.position = Vector2(button_size.x, 61)
	$TurnLeftButton.shape.extents = Vector2(button_size.x/2, button_size.y/2)
	$TurnLeftButton.position = Vector2(0,61)


func _input(event):
	if event.is_action_pressed("pause") and not tutorial:
		set_pause(not get_tree().paused)


func set_pause(value):
	if get_parent().get_node("InfoCharacter") != null:
		if !get_parent().get_node("InfoCharacter").visible:
			get_tree().paused = value
			$CanvasLayer2.visible = value


func _on_PlayAgainButton_button_up():
	AudioPlayer.play_sound()
	set_pause(false)


func _on_PauseButton_button_up():
	AudioPlayer.play_sound()
	set_pause(not get_tree().paused)


func _on_HomeButton_button_up():
	AudioPlayer.play_sound()
	get_tree().change_scene("res://UI/HomeScreen.tscn")
