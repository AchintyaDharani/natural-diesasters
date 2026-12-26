extends Button
## Neustart-Button.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent


## Hebt die Pause auf und startet das Level neu.
func _on_pressed() -> void:
	button_press_component._press_button()
	get_tree().paused = false
	Global.reset()
	get_tree().reload_current_scene()
