extends Control


func _physics_process(delta):
	$FlyingGameCharacter.position = Vector2((Main.player_position.x/100)+50, (Main.player_position.y/100)+50)
	$FlyingGameCharacter.rotation_degrees = Main.player_rotation
