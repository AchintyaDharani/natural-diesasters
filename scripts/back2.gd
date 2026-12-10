extends TextureButton
@onready var button_press_component: ButtonComponent = $ButtonPressComponent
@onready var credits = $"../../.."

func _on_pressed() -> void:
	button_press_component._press_button()
	credits.self_destruct()
