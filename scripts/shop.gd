extends Control
## Shop: Auswahl der Upgrade-Bäume.

@onready var tornado = preload("res://scenes/tornado_tree.tscn")
@onready var earthquake = preload("res://scenes/earthquake_tree.tscn")
@onready var lightning = preload("res://scenes/lightning_tree.tscn")
@onready var flood = preload("res://scenes/flood_tree.tscn")
@onready var backbtn = $"Top Right/HBoxContainer/Back"
@onready var buttons_array = $centre.get_children()
@onready var centre_pos = $centre.position
@onready var label = $Label
@export var radius = 100
var tree_open = false






## Ordnet die Buttons im Kreis an.
func _ready() -> void:
	var phi = (2*PI)/ len(buttons_array)
	var counter = 0
	for button in buttons_array:
		var angle = counter * phi - (PI/2)
		button.global_position = Vector2(centre_pos.x + radius * cos(angle),centre_pos.y + radius * sin(angle)) - (button.size / 2)* button.scale
		counter += 1
		print(button.size)


## Esc schliesst den Shop; zeigt den Namen beim Hovern.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("esc") and tree_open == false:
		backbtn._on_pressed()
		self._on_back_pressed()
	for button in buttons_array:
		if button.is_hovered():
			if button == $centre/Tornado:
				label.text = "Tornado"
			elif button == $centre/Earthquake:
				label.text = "Earthquake"
				
			elif button == $centre/Flood:
				label.text = "Flood"
			elif button == $centre/Lightning:
				label.text = "Lightning"
			else:
				label.text = "earfquake"
			break
		else:
			label.text = ""

## Öffnet den Tornado-Baum.
func _on_tornado_pressed() -> void:
	tree_open = true
	var instance = tornado.instantiate()
	add_child(instance)


## Schliesst den Shop.
func _on_back_pressed() -> void:
	get_parent().shop_open = false
	self.queue_free()


## Öffnet den Erdbeben-Baum.
func _on_earthquake_pressed() -> void:
	tree_open = true
	var instance = earthquake.instantiate()
	add_child(instance)


## Öffnet den Blitz-Baum.
func _on_lightning_pressed() -> void:
	tree_open = true
	var instance = lightning.instantiate()
	add_child(instance)


## Öffnet den Flut-Baum.
func _on_flood_pressed() -> void:
	tree_open = true
	var instance = flood.instantiate()
	add_child(instance)
