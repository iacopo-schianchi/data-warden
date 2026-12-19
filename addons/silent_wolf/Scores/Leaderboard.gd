tool
extends Control

const ScoreItem = preload("ScoreItem.tscn")
const SWLogger = preload("res://addons/silent_wolf/utils/SWLogger.gd")

var list_index = 0
# Replace the leaderboard name if you're not using the default leaderboard
var ld_name = "main"
var max_scores = 10

func _ready():
	print("SilentWolf.Scores.leaderboards: " + str(SilentWolf.Scores.leaderboards))
	print("SilentWolf.Scores.ldboard_config: " + str(SilentWolf.Scores.ldboard_config))
	
	Main.configure_silent_wolf()
	#var scores = SilentWolf.Scores.scores
	var scores = []
	if ld_name in SilentWolf.Scores.leaderboards:
		scores = SilentWolf.Scores.leaderboards[ld_name]
	var local_scores = SilentWolf.Scores.local_scores
	
	#if len(scores) > 0: 
	#	render_board(scores, local_scores)
	#else:
		# use a signal to notify when the high scores have been returned, and show a "loading" animation until it's the case...

	# Test with new account on other device
	
	#if Main.previous_high_score < Main.high_score:
	var scoreId = yield(SilentWolf.Scores.persist_score(Main.player_name, Main.high_score), "sw_score_posted")
	Main.score_id = scoreId
		#Main.previous_high_score = Main.high_score
		#SaveData.saveData()
	
	add_loading_scores_message()
	yield(SilentWolf.Scores.get_high_scores(), "sw_scores_received")
	hide_message()
	render_board(SilentWolf.Scores.scores, local_scores)
	
	$Board/PlayScore/TextMessage.text = "Loading your score..."
	$Board/PlayScore/PlayerScore.visible = false
	$Board/PlayScore/TextMessage.visible = true
	
	if Main.score_id == null:
		$Board/PlayScore/TextMessage.text = "Score not found"
		return
	
	print("Scores: " + str(SilentWolf.Scores.scores))
	
	yield(SilentWolf.Scores.get_score_position(Main.high_score), "sw_position_received")
	var position = SilentWolf.Scores.position
	
	$Board/PlayScore/PlayerScore/PlayerName.text = str(position-1) + ". " + Main.player_name
	$Board/PlayScore/PlayerScore/Score.text = str(get_score_string(Main.high_score))
		
	$Board/PlayScore/PlayerScore.visible = true
	$Board/PlayScore/TextMessage.visible = false


func render_board(scores, local_scores):
	var all_scores = scores
	if ld_name in SilentWolf.Scores.ldboard_config and is_default_leaderboard(SilentWolf.Scores.ldboard_config[ld_name]):
		all_scores = merge_scores_with_local_scores(scores, local_scores, max_scores)
		if !scores and !local_scores:
			add_no_scores_message()
	else:
		if !scores:
			add_no_scores_message()
	if !all_scores:
		for score in scores:
			add_item(score.player_name, get_score_string(score.score))#str(int(score.score)))
	else:
		for score in all_scores:
			add_item(score.player_name, get_score_string(score.score))#str(int(score.score)))


func get_score_string(score):
	var score_text = ""
	
	if score < 1000:
		score_text = str(score) + " kB"
	elif score < 1000000:
		score_text = str(round(score/100)/10) + " MB"
	elif score < 1000000000:
		score_text = str(round(score/100000)/10) + " GB"
	elif score < 1000000000000:
		score_text = str(round(score/100000000)/10) + " TB"
	else:
		score_text = str(round(score/100000000000)/10) + " PB"
	
	return score_text


func is_default_leaderboard(ld_config):
	var default_insert_opt = (ld_config.insert_opt == "keep")
	var not_time_based = !("time_based" in ld_config)
	return  default_insert_opt and not_time_based


func merge_scores_with_local_scores(scores, local_scores, max_scores=10):
	if local_scores:
		for score in local_scores:
			var in_array = score_in_score_array(scores, score)
			if !in_array:
				scores.append(score)
			scores.sort_custom(self, "sort_by_score");
	var return_scores = scores
	if scores.size() > max_scores:
		return_scores = scores.resize(max_scores)
	return return_scores


func sort_by_score(a, b):
	if a.score > b.score:
		return true;
	else:
		if a.score < b.score:
			return false;
		else:
			return true;


func score_in_score_array(scores, new_score):
	var in_score_array =  false
	if new_score and scores:
		for score in scores:
			if score.score_id == new_score.score_id: # score.player_name == new_score.player_name and score.score == new_score.score:
				in_score_array = true
	return in_score_array


func add_item(player_name, score):
	var item = ScoreItem.instance()
	list_index += 1
	item.get_node("PlayerName").text = str(list_index) + str(". ") + player_name
	item.get_node("Score").text = score
	item.margin_top = list_index * 100
	$"Board/HighScores/ScoreItemContainer".add_child(item)


func add_no_scores_message():
	var item = $"Board/MessageContainer/TextMessage"
	item.text = "No scores yet!"
	$"Board/MessageContainer".show()
	item.margin_top = 135


func add_loading_scores_message():
	var item = $"Board/MessageContainer/TextMessage"
	item.text = "Loading scores..."
	$"Board/MessageContainer".show()
	item.margin_top = 135


func hide_message():
	$"Board/MessageContainer".hide()


func clear_leaderboard():
	var score_item_container = $"Board/HighScores/ScoreItemContainer"
	if score_item_container.get_child_count() > 0:
		var children = score_item_container.get_children()
		for c in children:
			score_item_container.remove_child(c)
			c.queue_free()


func _on_CloseButton_pressed():
	var scene_name = SilentWolf.scores_config.open_scene_on_close
	SWLogger.info("Closing SilentWolf leaderboard, switching to scene: " + str(scene_name))
	#global.reset()
	get_tree().change_scene(scene_name)


func _on_HomeButton_button_up():
	AudioPlayer.play_sound()
	get_tree().change_scene("res://UI/HomeScreen.tscn")
