extends Node2D
@onready var obstaclespawner: Node2D = $obstaclespawner
@onready var ground: StaticBody2D = $ground
@onready var hud: CanvasLayer = $HUD


var score := 0
var high_score := 0
var save_file_path := "user//save_game.dat"
func _ready() -> void:
	load_high_score()
	hud.set_score(score)
	

func _on_player_game_started() -> void:
	obstaclespawner.start()
	hud.hide_start_message()


func _on_player_died() -> void:
	obstaclespawner.stop()
	ground.animation_player.pause()
	get_tree().call_group("obstacles", "stop")
	
	if score > high_score:
		high_score = score
		save_high_score()
	
	await get_tree().create_timer(0.3).timeout
	hud.show_game_over_screen(score, high_score)
	
	



func _on_player_scored() -> void:
	score += 1
	hud.set_score(score)
	
	
func save_high_score() -> void:
	var config := ConfigFile.new()
	config.set_value("game", "high_score", high_score)
	config.save("user://flappy_save.cfg")
	
	
	
	
func load_high_score() -> void:
	var config := ConfigFile.new()
	if config.load("user://flappy_save.cfg") == OK:
		high_score = int(config.get_value("game", "high_score",0)) 
		
	
