extends Button
## Beenden-Button.

@onready var button_press_component: ButtonComponent = $ButtonPressComponent


## Beendet das Spiel.
func _on_pressed() -> void:
	button_press_component._press_button()
	get_tree().quit()
