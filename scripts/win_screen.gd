extends CanvasLayer
## Gewonnen-Bildschirm.
@onready var win = load("res://scenes/levelscreen.tscn")

## Setzt die Werte zurück und lädt die Levelauswahl.
func _on_continue_win_pressed() -> void:
	Global.reset()
	get_tree().change_scene_to_packed(win)
