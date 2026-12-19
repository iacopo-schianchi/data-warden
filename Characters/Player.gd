extends KinematicBody2D

const ACCELERATION = 8
const SPEED = 480
const BOOST_SPEED = 780
const SCORE_DAMP = 2

export var tutorial_zone = false

var back_position = Vector2()
var rotation_speed = 0.06
var motion = Vector2()
var was_boosting = false
var on_track = true
var speed_damp = 1
var start_x = 0


func _ready():
	start_x = global_position.x
	Main.enemy_position = null
	if not tutorial_zone:
		$Camera2D.limit_left = Main.threat_start
	
	if Main.current_message_index == 5:
		Main.emit_signal("send_message")


func _process(_delta):
	Main.score = int(global_position.x/SCORE_DAMP - start_x / SCORE_DAMP)
	if Main.enemy_position != null:
		$Arrow.visible = true
		$Arrow.rotation = self.get_angle_to(Main.enemy_position)
	else:
		$Arrow.visible = false
	if not tutorial_zone:
		$Camera2D.limit_left = Main.threat_start


func _physics_process(_delta):
	if not tutorial_zone:
		check_track()
	
	back_position = $Position2D.global_position
	var total_speed = motion.x + motion.y
	var input_vector = Input.get_axis("left", "right")
	
	if input_vector == 0 and Input.is_action_pressed("left") and Input.is_action_pressed("right") and on_track:
		
		# Implement boost
		
		modulate = modulate.linear_interpolate(Color.red, 0.03)
		motion = motion.move_toward(Vector2(0, -1).rotated(rotation) * BOOST_SPEED * speed_damp, ACCELERATION)
		was_boosting = true
	else:
		# Limit rotation
		
		modulate = modulate.linear_interpolate(Color.white, 0.03)
		rotation_speed = (0.06*speed_damp)/(SPEED/clamp(total_speed, SPEED, BOOST_SPEED)*2)
		
		# Set rotation and normal speed
		
		rotation = lerp(rotation, rotation + input_vector, rotation_speed)
		motion = motion.move_toward(Vector2(0, -1).rotated(rotation) * SPEED * speed_damp, ACCELERATION)
		was_boosting = false
	
	Main.player_modulate = modulate
	Main.player_position = global_position
	Main.player_rotation = rotation_degrees
	
	motion = move_and_slide(motion)


func check_track():
	var overlapping_areas = $TrackArea.get_overlapping_areas()
	var is_on_track = false
	var damp = 0.4
	
	for area in overlapping_areas:
		if area.is_in_group("track_area"):
			is_on_track = true
			damp = 1
	
	speed_damp = damp
	on_track = is_on_track


func _on_TrackArea_area_entered(area):
	if area.is_in_group("threat"):
		die()
	elif area.is_in_group("tutorial_end_zone"):
		Main.emit_signal("finished_tutorial")
	elif area.is_in_group("message_area"):
		Main.emit_signal("send_message")
		area.queue_free()
	elif area.is_in_group("lap_start"):
		if Main.checkpoints_hit < Main.total_checkpoints and Main.in_lap:
			Main.emit_signal("invalid_lap")
			Main.checkpoints_hit = 0
			Main.in_lap = false
			
			return
		
		if Main.in_lap:
			Main.emit_signal("end_timer")
			Main.checkpoints_hit = 0
			Main.emit_signal("start_timer")
		else:
			Main.emit_signal("start_timer")
	elif area.is_in_group("checkpoint") and not area.get_node("CollisionShape2D").disabled and Main.in_lap:
		Main.checkpoints_hit += 1
		print(Main.checkpoints_hit)
		area.get_node("CollisionShape2D").set_deferred("disabled", true)
		#area.get_node("CollisionShape2D").disabled = true
	elif area.is_in_group("lap_exit") and Main.in_lap:
		Main.emit_signal("exit_lap")
		Main.in_lap = false


func die():
	Main.current_user += 1
	
	if Main.score > Main.high_score:
		Main.high_score = Main.score
		SaveData.saveData()
		if Main.current_user >= 10 and not Main.asked_review:
			Main.emit_signal("ask_review")
			Main.asked_review = true
		
	print("High score: " + str(Main.high_score))
	
	Main.enemy_position = null
	Main.emit_signal("player_died")
