extends Button
## Button in der Levelauswahl: startet Level 3.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent
@onready var lvl3 = preload("res://scenes/level_3.tscn")

## Lädt Level 3 und spielt die Klick-Animation ab.
func _on_pressed() -> void:
	get_tree().change_scene_to_packed(lvl3)
	$ButtonPressComponent._press_button()
