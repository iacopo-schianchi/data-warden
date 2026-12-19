extends Area2D

signal spawn_enemy

onready var spawn_timer = $SpawnTimer

var speed = 0
var timer = Timer.new()
var spawn_wait_time = 10
var random = RandomNumberGenerator.new()
var instance_enemy = preload("res://Characters/Enemies/SideEnemy.tscn")
var first = true

func _ready():
	random.randomize()
	spawn_wait_time = random.randf_range(4, 8)
	spawn_timer.connect("timeout", self, "spawn")
	
	timer.set_wait_time(1)
	timer.set_one_shot(true)
	add_child(timer)
	timer.start()
	
	yield(timer, "timeout")
	
	speed = 6.5
	
	spawn_timer.set_wait_time(random.randf_range(10, 14))
	spawn_timer.start()
	yield(spawn_timer, "timeout")


func spawn():
	if not first:
		spawn_timer.set_wait_time(random.randf_range(10, 14))
		var new_enemy = instance_enemy.instance()
		
		get_parent().call_deferred("add_child", new_enemy)
	first = false


func _process(_delta):
	Main.threat_start = global_position.x - 164.5
	if speed > 0:
		speed = clamp(speed+0.00001, 0, 9)
	
	var shader_effect = get_parent().get_node("CanvasLayer/Control/ColorRect")
	var start = global_position.x + 164.5
	
	var distance = 0.03 - clamp(abs(Main.player_position.x - start), 0, 1200)/40000
	
	shader_effect.material.set_shader_param("aberration", distance)


func _physics_process(_delta):
	global_position.y = Main.player_position.y
	global_position.x = global_position.move_toward(to_global(Vector2(10, 0)), speed).x
