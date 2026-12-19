extends Area2D


func _ready():
	Main.connect("finished_tutorial", self, "start_animation")


func _process(delta):
	Main.enemy_position = $CollisionShape2D.global_position


func start_animation():
	$AnimationPlayer3.play("Fade out")
	var timer = Timer.new()
	
	timer.set_wait_time(2)
	timer.set_one_shot(true)
	add_child(timer)
	timer.start()
	
	yield(timer, "timeout")
	
	get_tree().change_scene("res://World/World.tscn")
