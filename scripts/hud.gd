extends CanvasLayer


@onready var gameoverscreen: Control = $gameoverscreen


func _ready() -> void:
	pass




func hide_start_message() -> void:
	var tween: Tween = get_tree().create_tween()

	
	
func show_game_over_screen(score: int, high_score: int) -> void:
	gameoverscreen.init_screen(score, high_score)
	gameoverscreen.modulate.a = 0.0
	
	
	gameoverscreen.visible = true
	
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(gameoverscreen, "modulate:a", 1.0, 0.5)
	
	
	
	
	
func set_score(new_score: int) -> void:
	pass	
