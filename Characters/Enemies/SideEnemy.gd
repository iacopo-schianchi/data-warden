extends KinematicBody2D

var motion = Vector2()
var random = RandomNumberGenerator.new()
var timer = Timer.new()
var showing = false

func _ready():
	showing = true
	random.randomize()
	var player_speed = get_parent().get_node("Player").motion
	var y_offset = 350 * -(player_speed.y/abs(player_speed.y))
	if y_offset == 0:
		var i = random.randi_range(0, 1)
		if i == 0:
			y_offset = 350
		else:
			y_offset = -350
	
	global_position = Vector2(Main.player_position.x, Main.player_position.y + y_offset)
	motion = Vector2(player_speed.x, y_offset*-0.7)
	
	add_child(timer)
	timer.set_one_shot(true)
	timer.set_wait_time(5)
	timer.start()
	yield(timer, "timeout")
	
	showing = false
	$AnimationPlayer.play("Fade")


func _physics_process(_delta):
	motion = move_and_slide(motion)
	if showing:
		Main.enemy_position = global_position
	else:
		Main.enemy_position = null
