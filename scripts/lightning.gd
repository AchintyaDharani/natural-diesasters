extends Area2D
## Blitz: beschädigt alle Gebäude im Wirkungsbereich.

var building = []
var damage = 30
@onready var hitbox: CollisionShape2D = $CollisionShape2D
@onready var redraw = false
var level:int = -1:
	set(value):
		if value == level:
			return
		level = value
		_on_level_changed()


## Schaden je Stufe.
func _on_level_changed():
	match level:
		0:
			damage = 35
		1:
			damage = 45
		2:
			damage = 50
		3:
			damage = 55
		4:
			damage = 60
		5:
			damage = 65



## Inaktiv bis zur Aktivierung.
func _ready() -> void:
	process_mode = PROCESS_MODE_DISABLED

## Zeichnet den Wirkungsbereich (rot).
func _draw() -> void:
	if redraw == false:
		draw_circle(Vector2(0,0),hitbox.shape.radius, Color.RED)

# Called every frame. 'delta' is the elapsed time since the previous frame.
## Zeichnet einmal neu und übernimmt die Stufe.
func _process(_delta: float) -> void:
	if redraw != true:
		redraw = true
		queue_redraw()
	level = Global.lightning_level

## Merkt sich Gebäude im Bereich.
func _on_body_entered(body: Node2D) -> void:
	building.append(body)

## Fügt allen gemerkten Gebäuden Schaden zu.
func strike():
	for i in building:
		i.take_damage(damage, "lightning")

## Startet den Blitz.
func activate():
	process_mode = PROCESS_MODE_INHERIT
