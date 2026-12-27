extends Node2D
## Levellogik: Katastrophen platzieren, Gewinnen und Verlieren.
@onready var tornado = preload("res://scenes/tornado.tscn")
@onready var arrow = preload("res://scenes/arrow.tscn")
@onready var earthquake = preload("res://scenes/earthquake.tscn")
@onready var lightning = preload("res://scenes/lightning.tscn")
@onready var tsunami = preload("res://scenes/wave.tscn")
@onready var hud: CanvasLayer = $hud
@onready var win_screen = $win_screen
@onready var lose_screen = $lose_screen
@onready var f1: TileMapLayer = $FloodedLayer_1
@onready var f2: TileMapLayer = $FloodedLayer_2
@onready var f3: TileMapLayer = $FloodedLayer_3


var mouse_pos
var placing = false
var directing = false
var arrowdir
var scene
var e_placing = false
var t_placing
var counted_nados = 0

var counter_building := 0

var tornado_scaling
var earthquake_scaling = Vector2(1, 1)
var lightning_scaling = Vector2(.7, .7)
var arrow_scaling = Vector2(10, 10)

var max_tornados = 2
var tornado_level:int = 0:
	set(value):
		if value == tornado_level:
			return
		tornado_level = value
		_on_tornado_level_changed()
var switch = 0


## Setzt die maximale Anzahl Tornados je Stufe.
func _on_tornado_level_changed():
	match tornado_level:
		0:
			max_tornados = 2
		1:
			max_tornados = 3
		2:
			max_tornados = 4
		3:
			max_tornados = 5
		4:
			max_tornados = 6
		5:
			max_tornados = 7




# Called when the node enters the scene tree for the first time.
## Verbindet die Gebäude-Signale.
func _ready() -> void:
	win_screen.hide()
	lose_screen.hide()
	for child in get_children():
		if child.has_signal("destroyed_building"):
			child.destroyed_building.connect(_on_building_destroyed)
	
## Zählt zerstörte Gebäude; sind alle zerstört, ist das Level gewonnen.
func _on_building_destroyed() -> void:
	counter_building += 1
	if counter_building == len(get_tree().get_nodes_in_group("buildings")):
		win_screen.show()
		hud.process_mode = Node.PROCESS_MODE_DISABLED
		win_screen.get_child(3).play()

## Prüft das Tornado-Limit und steuert das Platzieren mit der Maus.
func _process(_delta: float) -> void:
	tornado_level = Global.tornado_level
	
	var counter = 0
	for i in self.get_children():
		if i is CharacterBody2D:
			counter += 1
	counted_nados = counter
	if counted_nados == max_tornados and switch == 0:
		hud.lock_nado()
		hud.maxt.show()
		switch = 1
	elif counted_nados != max_tornados and switch == 1:
		hud.unlock_nado()
		hud.maxt.hide()
		switch = 0
	
	mouse_pos = get_global_mouse_position()
	if directing == true:
		arrowdir.look_at(mouse_pos)
		if Input.is_action_just_pressed("Click"):
			directing = false
			scene.update_direction(mouse_pos - scene.position)
			scene.activate()
			arrowdir.queue_free()
			hud.unblur()
			hud.enable_button()
	if placing == true:
		hud.blur()
		scene.position = mouse_pos
		if Input.is_action_just_pressed("Click"):
			var instance = arrow.instantiate()
			add_child(instance)
			instance.position = mouse_pos + Vector2(0, 100) * tornado_scaling
			instance.scale = arrow_scaling
			arrowdir = instance
			directing = true
			placing = false
	if e_placing == true:
		hud.blur()
		scene.position = mouse_pos
		if Input.is_action_just_pressed("Click"):
			move_child(scene,8)
			e_placing = false
			scene.activate()
			hud.unblur()
			hud.enable_button()
	if t_placing == true:
		hud.blur()
		scene.position = mouse_pos
		if Input.is_action_just_pressed("Click"):
			t_placing = false
			scene.activate()
			hud.unblur()
			hud.enable_button()
	
	
	
	
## Erzeugt einen Tornado, der platziert und ausgerichtet wird.
func spawn_tornado():
	hud.disable_button()
	var instance = tornado.instantiate()
	add_child(instance)
	scene = instance
	#instance.scale = tornado_scaling
	tornado_scaling = instance.scale
	placing = true
	
	
## Erzeugt ein Erdbeben zum Platzieren.
func spawn_earthquake():
	hud.disable_button()
	var instance = earthquake.instantiate()
	add_child(instance)
	move_child(instance, -1)
	scene = instance
	instance.scale = earthquake_scaling
	e_placing = true
	
	
## Erzeugt einen Blitz zum Platzieren.
func spawn_lightning():
	hud.disable_button()
	var instance = lightning.instantiate()
	add_child(instance)
	scene = instance
	instance.scale = lightning_scaling
	t_placing = true
	
	
## Startet eine Flutwelle.
func spawn_tsunami():
	var instance = tsunami.instantiate()
	add_child(instance)

## Blendet die Wasserebene zum Flutstand ein.
func flood():
	match Global.flood_level:
		1:
			f1.visible = true
		2:
			f2.visible = true
		3:
			f3.visible = true
		_:
			pass


## Zeigt den Verloren-Bildschirm.
func _on_hud_lost() -> void:
	lose_screen.show()
	hud.process_mode = Node.PROCESS_MODE_DISABLED
	lose_screen.get_child(3).play()
