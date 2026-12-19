extends Control

var start_time = 0


func _ready():
	Main.connect("start_timer", self, "start_timer")
	Main.connect("end_timer", self, "end_timer")
	Main.connect("invalid_lap", self, "invalid_lap")
	
	if Main.fastest_training_lap != -1:
		$Label.text = "%s" % "Fastest lap: " + get_lap_string(Main.fastest_training_lap)
	else:
		$Label.text = "%s" % "Fastest lap: --:--"


func get_lap_string(time):
	var mins = int(time/60)
	return str(mins) + ":" + str(time-(60*mins))


func _on_HomeButton_button_up():
	get_tree().change_scene("res://UI/HomeScreen.tscn")


func invalid_lap():
	$AnimationPlayer.play("InvalidLap")


func start_timer():
	start_time = OS.get_ticks_msec()
	Main.in_lap = true


func end_timer():
	Main.checkpoints_hit = 0
	var seconds_elapsed = (OS.get_ticks_msec() - start_time) / 1000.0
	print("Seconds elapsed: " + str(seconds_elapsed))
	if seconds_elapsed < Main.fastest_training_lap or Main.fastest_training_lap == -1:
		Main.fastest_training_lap = seconds_elapsed
		SaveData.saveData()
		$Label.text = "%s" % "New fastest lap: " + get_lap_string(seconds_elapsed)
	else:
		$Label.text = "%s" % "Fastest lap: " + get_lap_string(Main.fastest_training_lap) + " | Last lap: " + get_lap_string(seconds_elapsed)
	Main.in_lap = false 
