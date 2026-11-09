extends Node

signal game_paused

func pause_game(pause: bool):
	get_tree().paused = pause
	
	if pause:
		game_paused.emit()
		
func change_scene(scene: String):
	get_tree().change_scene_to_file(scene)
