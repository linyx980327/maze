extends Node

var has_key: bool = false
var player_health: int = 3

func reset_game():
	has_key = false
	player_health = 3
	get_tree().reload_current_scene()
