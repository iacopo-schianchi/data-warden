extends Control

var current_score_id = null


func _ready():
	SilentWolf.configure({
		"api_key" : Config.SILENT_WOLF_API_KEY,
		"game_id" : Config.GAME_ID,
		"game_version" : Config.GAME_VERSION,
		"log_level": Config.LOG_LEVEL
	})
	
	if Main.high_score != 0:
		print("Add score: " + str(Main.high_score))
		add_score(Main.player_name, Main.high_score)
	
	# Add leaderboard UI and ask for username at start of game
	set_top_board()


func set_top_board():
	var scores = get_highest_scores()
	
	for i in range(10):
		var label = get_node("HBoxContainer/TopLeaderboard/High" + str(i+1))
		label.text = str(i+1) + ". " + scores.get(i).player_name + " - " + scores.get(i).score


func clear_board():
	SilentWolf.Scores.wipe_leaderboard()


func add_score(player_name, score):
	var score_id = yield(SilentWolf.Scores.persist_score(player_name, score), "sw_score_posted")
	print("Score persisted successfully: " + str(score_id))
	current_score_id = score_id


func get_near_scores(player_name):
	var player_scores = yield(SilentWolf.Scores.get_scores_by_player(player_name), "sw_player_scores_received")
	print("Got player scores: " + str(player_scores))
	print("Got: " + str(player_scores.size()) + " scores for player: " + str(player_name))
	print("Does player have scores? " + str(player_scores.size() > 0))


func get_highest_scores():
	yield(SilentWolf.Scores.get_high_scores(), "sw_scores_received")
	return SilentWolf.Scores.scores
