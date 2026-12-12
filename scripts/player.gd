extends RigidBody2D
class_name Player

@onready var flapsound: AudioStreamPlayer2D = $flapsound

@onready var hit: AudioStreamPlayer2D = $hit
@onready var coin: AudioStreamPlayer2D = $coin

signal game_started
signal died
signal scored
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var score: Label = %score
var started := false
var is_alive := true
var flap_force := -440.0
var flap_angular_force := -8.0
var maximum_rotation_up := -30.0
var maximum_rotation_down := 90.0
var coin_cointer = 0
var falling_angular_velocity := 5.0




func _physics_process(_delta:float)-> void:
	if Input.is_action_just_pressed("flap") && is_alive:
		if !started:
			start_game()
		flap()	
	if rotation_degrees <= maximum_rotation_up:
		rotation_degrees = maximum_rotation_up
		angular_velocity = 0.0
	if linear_velocity.y > 0.0:
		if rotation_degrees <= maximum_rotation_down:
			angular_velocity = falling_angular_velocity 
		else:
			angular_velocity = 0.0

func start_game() -> void:
	started = true
	
	gravity_scale = 1.0
	game_started.emit()
	
func flap() -> void:
	
	linear_velocity.y = flap_force
	angular_velocity = flap_angular_force 
	animation_player.play("flap")
	flapsound.play()

func die() -> void:
	if is_alive:
		is_alive = false
		died.emit()
	else:
		hit.play()	
		
func score_point() -> void:
	if is_alive:
		scored.emit()
	else:
		coin.play()	
		
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		set_coin(coin_cointer + 1) 
func set_coin(new_coin_coint: int) -> void:
	coin_cointer = new_coin_coint
	score.text = "Coin Count:" + str(coin_cointer)
	
	
