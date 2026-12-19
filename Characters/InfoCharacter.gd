extends Control

export var tutorial = true

onready var animationPlayer = $AnimationPlayer

var text_speed = 0.025
var index = 0
var message_finished = false
var can_message = true
var timer = Timer.new()

var final_pause_timer = Timer.new()

func _ready():
	Main.connect("send_message", self, "show_message")
	
	timer.set_wait_time(text_speed)
	timer.set_one_shot(true)
	self.add_child(timer)
	
	if tutorial:
		final_pause_timer.set_wait_time(2.5)
	else:
		final_pause_timer.set_wait_time(4)
	final_pause_timer.set_one_shot(true)
	self.add_child(final_pause_timer)
	
	$TextBox.text = "%s" % ""


func show_message():
	get_tree().paused = true
	self.visible = true
	
	var message = Main.messages[Main.current_message_index]
	var output = ""
	
	animationPlayer.play("Talking")
	for i in len(message):
		output += message[i]
		$TextBox.text = "%s" % output
		timer.start()
		yield(timer, "timeout")

	animationPlayer.stop()
	Main.current_message_index += 1
	
	hide_message()


func hide_message():
	final_pause_timer.start()
	yield(final_pause_timer, "timeout")
	
	self.visible = false
	get_tree().paused = false
	Main.emit_signal("message_ended")
