extends Button
## Button in der Levelauswahl: startet Level 2.
@onready var button_press_component: ButtonComponent = $ButtonPressComponent
@onready var lvl2 = preload("res://scenes/level_2.tscn")

## Lädt Level 2 und spielt die Klick-Animation ab.
func _on_pressed() -> void:
	get_tree().change_scene_to_packed(lvl2)
	$ButtonPressComponent._press_button()
