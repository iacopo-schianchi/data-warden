extends Node

const Config = preload("res://config/config.gd")

signal player_died
signal finished_tutorial
signal send_message
signal message_ended
signal start_timer
signal end_timer
signal invalid_lap
signal exit_lap
signal ask_review

const total_checkpoints = 10

var random = RandomNumberGenerator.new()
var player_name = ""

var in_lap = false

var checkpoints_hit = 0

var intro_played = false
var player_modulate = Color.white
var player_position = Vector2()
var player_rotation = 90
var threat_start = 0
var enemy_position = null
var score = 0
var fastest_training_lap = -1

var high_score = 0
var previous_high_score = 0
var current_user = 0

var score_id = null
var first_open = true
var opened_practice = false

var messages = [
	"This is not a drill! The system has been hacked and we must initiate the data saving protocol NOW!",
	"Follow the guiding arrow to reach the signal.",
	"The signal is moving. Press the left side of the screen to turn left.",
	"Press the right side to turn right",
	"We have no time to waste! Go faster by pressing both sides simultaneously",
	"I believe in you! Travel as far as you can to save as much of user_0's data before the virus reaches you. Watch out for the side attacks!",
	"This is the practice arena. Practice your skills here to do better during the data saving operations."
]
var current_message_index = 0
var asked_review = false


func _ready():
	configure_silent_wolf()


func configure_silent_wolf():
	SilentWolf.configure({
		"api_key" : Config.SILENT_WOLF_API_KEY,
		"game_id" : Config.GAME_ID,
		"game_version" : Config.GAME_VERSION,
		"log_level": Config.LOG_LEVEL
	})


func add_score(player_name, score):
	print("Add score")
	print("Score persisted successfully: " + str(score_id))
