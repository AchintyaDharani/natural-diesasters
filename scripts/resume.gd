extends Button
## Fortsetzen-Button.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent
@onready var pausemenu = $"../../.."

## Spielt die Klick-Animation ab.
func _on_pressed() -> void:
	button_press_component._press_button()
