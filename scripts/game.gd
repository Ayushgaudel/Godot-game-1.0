extends Node2D
@onready var obstaclespawner: Node2D = $obstaclespawner


func _on_player_game_started() -> void:
	obstaclespawner.start()
