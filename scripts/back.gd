extends TextureButton
## Zurück-Button.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent

## Spielt die Klick-Animation ab.
func _on_pressed() -> void:
	button_press_component._press_button()
	if button_press_component:
		button_press_component._press_button()
