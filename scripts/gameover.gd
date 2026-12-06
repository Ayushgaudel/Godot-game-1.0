extends Control
@onready var scorelabel: Label = $Panel/scorelabel
@onready var high_scorelabel: Label = $"Panel/high scorelabel"


func init_screen(score: int, best: int) -> void:
	scorelabel.text = "SCORE:" + str(score)
	high_scorelabel.text = "BEST:" + str(best)
	
	


func _on_retrybutton_pressed() -> void:
	get_tree().reload_current_scene()
	
