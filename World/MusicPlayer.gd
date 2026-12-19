extends AudioStreamPlayer

onready var animation_player = $AnimationPlayer

var random = RandomNumberGenerator.new()
var music_files

var possible_music
var previous_file
var timer = Timer.new()

func _ready():
	random.randomize()
	music_files = [load("res://Assets/Audio/Music/Blissful-Trance.mp3"), 
load("res://Assets/Audio/Music/Quirky-Runner_Looping.mp3"), 
load("res://Assets/Audio/Music/Techno-Dreaming_Looping.mp3"),
load("res://Assets/Audio/Music/TechnoTronic2.mp3"),
load("res://Assets/Audio/Music/TechnoTronic.mp3")]
	possible_music = music_files

	timer.set_one_shot(true)
	add_child(timer)
	
	set_random_stream(0)


func set_random_stream(wait_time):
	var new_file = possible_music[random.randi_range(0, len(possible_music)-1)]

	while new_file == null:
		new_file = possible_music[random.randi_range(0, len(possible_music)-1)]

	if wait_time != 0:
		animation_player.play("fade_out")
		
		yield(animation_player, "animation_finished")
		
		self.stop()
	self.stream = new_file
	
	animation_player.play("fade_in")
	
	self.play()
	
	possible_music.append(previous_file)
	previous_file = new_file
	possible_music.remove(possible_music.find(new_file))


func _on_MusicPlayer_finished():
	set_random_stream(2)
