extends Control
## Hauptmenü.
@onready var lvl1 = preload("res://scenes/levelscreen.tscn")
@onready var settings = preload("res://scenes/settings.tscn")
@onready var credits = preload("res://scenes/credits.tscn")

## Wechselt zur Levelauswahl.
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(lvl1)


## Öffnet die Einstellungen.
func _on_settings_button_pressed() -> void:
	var instance = settings.instantiate()
	add_child(instance)


## Öffnet die Credits.
func _on_credits_pressed() -> void:
	var instance = credits.instantiate()
	add_child(instance)
