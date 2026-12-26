extends Control
## Upgrade-Baum: Flut. Speichert die Stufe in Global.wave_level.

@onready var tree = $ScrollContainer/CenterContainer/VBoxContainer
@onready var list = []
@onready var label = $VBoxContainer2/Label
@onready var cost = $VBoxContainer2/cost
var costs = [550, 650, 700, 850, 1100]
var explanations = [
	"Increases damage by 200%",
	"Increases damage by 33%",
	"Increases damage by 25%",
	"Increases damage by 20%",
	"Increases damage by 33%"
]
@onready var back: TextureButton = $"Top Right/HBoxContainer/Back"
@onready var texture_button_1: TextureButton = $ScrollContainer/CenterContainer/VBoxContainer/TextureButton1
@onready var texture_button_2: TextureButton = $ScrollContainer/CenterContainer/VBoxContainer/TextureButton2
@onready var texture_button_3: TextureButton = $ScrollContainer/CenterContainer/VBoxContainer/TextureButton3
@onready var texture_button_4: TextureButton = $ScrollContainer/CenterContainer/VBoxContainer/TextureButton4
@onready var texture_button_5: TextureButton = $ScrollContainer/CenterContainer/VBoxContainer/TextureButton5

## Sammelt alle Upgrade-Buttons.
func _ready() -> void:
	for i in tree.get_children():
		if i is TextureButton:
			list.append(i)

## Schaltet die nächste Stufe frei und zeigt Beschreibung und Preis beim Hovern.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		self._on_back_pressed()
	var counter = Global.wave_level
	if Global.wave_level < len(list):
		list[Global.wave_level].disabled = false
	for i in list:
		if counter == 0:
			pass
		else:
			i.disabled = true
			counter -= 1
		if i.is_hovered():
			label.text = explanations[list.find(i)]
			cost.text = "Cost:" + str(costs[list.find(i)])
			break
		else:
			label.text = ""
			cost.text = ""

## Schliesst den Upgrade-Baum.
func _on_back_pressed() -> void:
	self.get_parent().tree_open = false
	self.queue_free()
	back.get_child(0)._press_button()


## Kauft Stufe 1, falls genug Münzen vorhanden sind.
func _on_texture_button_1_pressed() -> void:
	if Global.coins >= costs[0]:
		Global.wave_level = 1
		Global.coins -= costs[0]
		texture_button_1.get_child(0)._press_button()
	else:
		pass


## Kauft Stufe 2, falls genug Münzen vorhanden sind.
func _on_texture_button_2_pressed() -> void:
	if Global.coins >= costs[1]:
		Global.wave_level = 2
		Global.coins -= costs[1]
		texture_button_2.get_child(0)._press_button()
	else:
		pass


## Kauft Stufe 3, falls genug Münzen vorhanden sind.
func _on_texture_button_3_pressed() -> void:
	if Global.coins >= costs[2]:
		Global.wave_level = 3
		Global.coins -= costs[2]
		texture_button_3.get_child(0)._press_button()
	else:
		pass


## Kauft Stufe 4, falls genug Münzen vorhanden sind.
func _on_texture_button_4_pressed() -> void:
	if Global.coins >= costs[3]:
		Global.wave_level = 4
		Global.coins -= costs[3]
		texture_button_4.get_child(0)._press_button()
	else:
		pass


## Kauft Stufe 5, falls genug Münzen vorhanden sind.
func _on_texture_button_5_pressed() -> void:
	if Global.coins >= costs[4]:
		Global.wave_level = 5
		Global.coins -= costs[4]
		texture_button_5.get_child(0)._press_button()
	else:
		pass
