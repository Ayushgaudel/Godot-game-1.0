extends Node2D
@onready var obstaclespawner: Node2D = $obstaclespawner
@onready var ground: StaticBody2D = $ground
@onready var hud: CanvasLayer = $HUD


var score := 0

func _ready() -> void:
	hud.set_score(score)
	hud.hide_start_message()






func _on_player_game_started() -> void:
	obstaclespawner.start()


func _on_player_died() -> void:
	obstaclespawner.stop()
	ground.animation_player.pause()
	get_tree().call_group("obstacles", "stop")
	
	hud.show_gameoverscreen(score, 123)


func _on_player_scored() -> void:
	score += 1
	hud.set_score(score)
