extends CharacterBody2D
var speed := -230
@onready var coin = $coin

func _ready() -> void:
	coin.position.y += randf_range(-75, 60)
	
	
func _physics_process(_delta: float) -> void:
	
	
	
	velocity.x = speed
	move_and_slide()
	
	
	if global_position.x < -200.0:
		queue_free()

func _on_pipetop_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()





func _on_pipebottom_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()


func _on_scorearea_body_entered(body: Node2D) -> void:
	if body is Player:
		body.score_point()
		
		
func stop() -> void:
	speed = 0.0
