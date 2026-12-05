extends Node2D
@onready var spawntimer: Timer = $Spawntimer

var obstacle_scene: PackedScene = preload("res://scene/obstacle.tscn")

var max_y_pos := 350.0
var min_y_pos := 10.0


func _on_spawntimer_timeout() -> void:
	var obstacle = obstacle_scene.instantiate()
	add_child(obstacle)
	obstacle.position.y = randf_range(min_y_pos , max_y_pos )
	
	
	



func start() -> void:
	spawntimer.start()
  
func stop() -> void:
	spawntimer.stop()
