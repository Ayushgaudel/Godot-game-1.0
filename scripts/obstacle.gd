extends CharacterBody2D
var speed := -230
func _physics_process(_delta: float) -> void:
	
	
	
	velocity.x = speed
	move_and_slide()
	
	
	if global_position.x < -200.0:
		queue_free()



func _on_pipe_body_entered(body: Node2D) -> void:
	pass


func _on_pipebottom_body_entered(body: Node2D) -> void:
	if body is Player:
		print("Player touched the pipe")


func _on_scorearea_body_entered(body: Node2D) -> void:
	if body is Player:
		print("Player scored!")
