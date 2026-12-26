extends TextureButton
## Zurück-Button der Credits.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent
@onready var credits = $"../../.."

## Animiert den Button und schliesst die Credits.
func _on_pressed() -> void:
	button_press_component._press_button()
	credits.self_destruct()
