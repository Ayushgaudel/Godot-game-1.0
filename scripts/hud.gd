extends CanvasLayer
@onready var score_label: Label = $ScoreLabel

@onready var startmessage: TextureRect = $startmessage

@onready var gameoverscreen: Control = $gameoverscreen


func _ready() -> void:
	startmessage.visible = true
	gameoverscreen.visible = false

func set_score(new_score: int) -> void:
	score_label.text = str(new_score)


func hide_start_message() -> void:
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(startmessage, "modulate:a", 0.0, 0.5)
	
	
func show_game_over_screen(score: int, high_score: int) -> void:
	gameoverscreen.init_screen(score, high_score)
	gameoverscreen.modulate.a = 0.0
	
	
	gameoverscreen.visible = true
	
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(gameoverscreen, "modulate:a", 1.0, 0.5)
