extends Line2D

var player


func _ready():
	set_as_toplevel(true)
	self.z_index = -1
	player = get_parent()


func _physics_process(_delta):
	modulate = Main.player_modulate
	set_point(player.back_position)



func set_point(new_position):
	add_point(new_position, -1)
	if points.size() >= 70:
		remove_point(0)
