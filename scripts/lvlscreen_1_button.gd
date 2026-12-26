extends Button
## Button in der Levelauswahl: startet Level 1.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent
@onready var lvl1 = preload("res://scenes/level_1.tscn")

## Lädt Level 1 und spielt die Klick-Animation ab.
func _on_pressed() -> void:
	get_tree().change_scene_to_packed(lvl1)
	$ButtonPressComponent._press_button()
