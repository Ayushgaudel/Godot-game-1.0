extends Node2D
@onready var obstaclespawner: Node2D = $obstaclespawner
@onready var ground: StaticBody2D = $ground

var score := 0
func _on_player_game_started() -> void:
	obstaclespawner.start()


func _on_player_died() -> void:
	obstaclespawner.stop()
	ground.animation_player.pause()
	get_tree().call_group("obstacles", "stop")


func _on_player_scored() -> void:
	pass # Replace with function body.
