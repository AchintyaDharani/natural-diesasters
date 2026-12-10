extends Control
@onready var lvl1 = preload("res://scenes/levelscreen.tscn")
@onready var settings = preload("res://scenes/settings.tscn")
@onready var credits = preload("res://scenes/credits.tscn")

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(lvl1)


func _on_settings_button_pressed() -> void:
	var instance = settings.instantiate()
	add_child(instance)


func _on_credits_pressed() -> void:
	var instance = credits.instantiate()
	add_child(instance)
