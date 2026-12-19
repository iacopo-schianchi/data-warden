extends Node2D


func _ready():
	Main.connect("end_timer", self, "reset_checkpoints")
	Main.connect("invalid_lap", self, "reset_checkpoints")
	Main.connect("exit_lap", self, "reset_checkpoints")


func reset_checkpoints():
	print("Reset checkpoints")
	for area in self.get_children():
		#area.get_node("CollisionShape2D").disabled = false
		area.get_node("CollisionShape2D").set_deferred("disabled", false)

# Scene 1: tutorial scene with "no time to waste" message
# Scene 2: playing game (1 normal and 1 dodging enemy)
# Scene 3: practice arena lap start
# Scene 4: leaderboard
