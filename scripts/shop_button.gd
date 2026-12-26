extends TextureButton
## Shop-Button.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent

## Verbindet das pressed-Signal.
func _ready() -> void:
	pressed.connect(_on_pressed)

## Spielt die Klick-Animation ab.
func _on_pressed() -> void:
	button_press_component._press_button()
	if button_press_component:
		button_press_component._press_button()
