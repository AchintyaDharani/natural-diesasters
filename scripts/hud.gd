extends CanvasLayer
## Spielanzeige: Katastrophen-Buttons, Cooldowns, Shop und Pause.

@onready var map_1: Node2D = $".."
@onready var color_rect: ColorRect = $ColorRect
@onready var button: TextureButton = $Bottom/HBoxContainer2/Button
@onready var cd: Timer = $Bottom/HBoxContainer2/Button/cooldown_nado
@onready var label: Label = $Bottom/HBoxContainer2/Button/Label
@onready var button2: TextureButton = $Bottom/HBoxContainer2/Button2
@onready var cd2: Timer = $Bottom/HBoxContainer2/Button2/cooldown_quake
@onready var label2: Label = $Bottom/HBoxContainer2/Button2/Label
@onready var button3: TextureButton = $Bottom/HBoxContainer2/Button3
@onready var button4: TextureButton = $Bottom/HBoxContainer2/Button4
@onready var cd3: Timer = $Bottom/HBoxContainer2/Button3/cooldown_lightning
@onready var cd4: Timer = $Bottom/HBoxContainer2/Button4/cooldown_flood
@onready var label3: Label = $Bottom/HBoxContainer2/Button3/Label
@onready var label4: Label = $Bottom/HBoxContainer2/Button4/Label
@onready var pausebtn = $"Top Left/HBoxContainer/Pause"
@onready var maxt = $Bottom/HBoxContainer2/Button/Label2
@onready var shop: PackedScene = preload("res://scenes/shop.tscn")
@onready var pausemenu = preload("res://scenes/pause_menu.tscn")
var shop_open = false
var t_locked = false

signal lost

var level:int = -1:
	set(value):
		if value == level:
			return
		level = value
		_on_level_changed()


## Passt den Tornado-Cooldown an die Stufe an.
func _on_level_changed():
	match level:
		0:
			cd.wait_time = 3
		1:
			cd.wait_time = 2.8
		2: 
			cd.wait_time = 2.5
		3:
			cd.wait_time = 2.3
		4:
			cd.wait_time = 2.2
		5:
			cd.wait_time = 2.1

# Called when the node enters the scene tree for the first time.
## Blendet Limit-Hinweis und Abdunkelung aus.
func _ready() -> void:
	maxt.hide()
	color_rect.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
## Esc öffnet die Pause; aktualisiert die Cooldown-Anzeigen.
func _process(_delta: float) -> void:
	level = Global.tornado_level
	if Input.is_action_just_pressed("esc") and shop_open == false:
		pausebtn._on_pressed()
		self._on_pause_pressed()
	if cd.time_left > 0:
		label.text = str(snapped(cd.time_left, 0.1))
	else:
		label.text = ""
	if cd2.time_left > 0:
		label2.text = str(snapped(cd2.time_left, 0.1))
	else:
		label2.text = ""
	if cd3.time_left > 0:
		label3.text = str(snapped(cd3.time_left, 0.1))
	else:
		label3.text = ""
	if cd4.time_left > 0:
		label4.text = str(snapped(cd4.time_left, 0.1))
	else:
		label4.text = ""


## Tornado-Button.
func _on_button_pressed() -> void:
	button.disabled = true
	cd.start()
	map_1.spawn_tornado()

## Dunkelt den Bildschirm ab.
func blur():
	color_rect.visible = true

## Hebt die Abdunkelung auf.
func unblur():
	color_rect.visible = false
	
## Sperrt Buttons und pausiert Cooldowns während des Platzierens.
func disable_button():
	button.disabled = true
	button2.disabled = true
	button3.disabled = true
	cd.paused = true
	cd2.paused = true
	cd3.paused = true
	cd4.paused = true

## Gibt Buttons und Cooldowns wieder frei.
func enable_button():
	if cd.time_left == 0 and t_locked == false:
		button.disabled = false
	if cd2.time_left == 0:
		button2.disabled = false
	if cd3.time_left == 0:
		button3.disabled = false
	cd.paused = false
	cd2.paused = false
	cd3.paused = false
	cd4.paused = false



## Öffnet den Shop.
func _on_shop_pressed() -> void:
	shop_open = true
	var instance = shop.instantiate()
	add_child(instance)


## Erdbeben-Button.
func _on_button_2_pressed() -> void:
	button2.disabled = true
	cd2.start()
	map_1.spawn_earthquake()


## Pausiert das Spiel und öffnet das Pausenmenü.
func _on_pause_pressed() -> void:
	get_tree().paused = true
	var instance = pausemenu.instantiate()
	add_child(instance)


## Blitz-Button.
func _on_button_3_pressed() -> void:
	button3.disabled = true
	cd3.start()
	map_1.spawn_lightning()


## Tornado wieder verfügbar, sofern nicht gesperrt.
func _on_cooldown_nado_timeout() -> void:
	if t_locked == false:
		button.disabled = false


## Erdbeben wieder verfügbar.
func _on_cooldown_quake_timeout() -> void:
	button2.disabled = false


## Blitz wieder verfügbar.
func _on_cooldown_lightning_timeout() -> void:
	button3.disabled = false

## Sperrt den Tornado-Button (Limit erreicht).
func lock_nado():
	t_locked = true
	button.disabled = true

## Entsperrt den Tornado-Button.
func unlock_nado():
	t_locked = false
	button.disabled = false


## Flut-Button.
func _on_button_4_pressed() -> void:
	button4.disabled = true
	cd4.start()
	map_1.spawn_tsunami()


## Flut wieder verfügbar.
func _on_cooldown_flood_timeout() -> void:
	button4.disabled = false


## Zeit abgelaufen: Level verloren.
func _on_timer_timeout() -> void:
	lost.emit()
