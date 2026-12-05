extends Node2D
@onready var spawntimer: Timer = $Spawntimer

var obstacle_scene: PackedScene = preload("res://scene/obstacle.tscn")

func _on_spawntimer_timeout() -> void:
	var obstacle = obstacle_scene.instantiate()
	add_child(obstacle)
	obstacle.position.y = randf_range(10.0, 350.0)
	
	
	



func start() -> void:
	spawntimer.start()
  
func stop() -> void:
	spawntimer.stop()
