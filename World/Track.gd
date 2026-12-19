extends Node2D

var random_number_generator = RandomNumberGenerator.new()
var last_position = Vector2(457, 89)
var tracks
var current_tracks = []


func _ready():
	last_position = Vector2(457, 89)
	Main.player_position = last_position
	tracks = [$StoredTrackPieces/TrackPiece1,
$StoredTrackPieces/TrackPiece2, $StoredTrackPieces/TrackPiece3, 
$StoredTrackPieces/TrackPiece4, $StoredTrackPieces/TrackPiece5, 
$StoredTrackPieces/TrackPiece6, $StoredTrackPieces/TrackPiece7,
$StoredTrackPieces/TrackPiece8, $StoredTrackPieces/TrackPiece9, 
$StoredTrackPieces/TrackPiece10, $StoredTrackPieces/TrackPiece11, 
$StoredTrackPieces/TrackPiece12, $StoredTrackPieces/TrackPiece13]
	random_number_generator.randomize()
	for _i in range(6):
		add_track(_i == 0)

func _process(_delta):
	if len(current_tracks) >= 6:
		if threat_passed(current_tracks[1]) or player_passed(current_tracks[-2]):
			add_track()
			if threat_passed(current_tracks[1]):
				var first_track = current_tracks[0]
				current_tracks.pop_front()
				first_track.queue_free()


func threat_passed(track):
	return track.get_node("Start").global_position.x < Main.threat_start


func player_passed(track):
	return track.get_node("Start").global_position.x < Main.player_position.x


func add_track(first = false):
	var random_track = 6
	if not first:
		random_track = random_number_generator.randi_range(0, 12)
	
	
	var track = tracks[random_track]
	var new_track = track.duplicate()
	var translation = -150
	
	$VisibleTrackPieces.add_child(new_track)
	
	current_tracks.append(new_track)
	
	if random_track >= 7:
		translation = 150
	new_track.visible = true
	new_track.global_position = Vector2(last_position.x, last_position.y + translation)
	last_position = new_track.get_node("End").global_position
