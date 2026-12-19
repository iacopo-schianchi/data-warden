extends Node


func play_music():
	if !$Music.playing:
		$Music.play()


func stop_music():
	$Music.stop()


func play_sound():
	if !$Effect.playing:
		$Effect.play()


func stop_sound():
	$Effect.stop()
