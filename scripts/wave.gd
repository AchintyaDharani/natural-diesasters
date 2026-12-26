extends Area2D
## Flutwelle: beschädigt Gebäude und erhöht den Wasserstand.

var damage = 5
@onready var levelscn = $".."
var list = []
var counter = 1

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
			damage = 1

		1:
			damage = 3

		2: 
			damage = 4

		3:
			damage = 5

		4:
			damage = 6

		5:
			damage = 8

## Übernimmt die aktuelle Stufe.
func _process(_delta: float) -> void:
	level = Global.wave_level

## Erhöht den Wasserstand, falls die Upgrade-Stufe reicht.
func increase_flood_level():
	if Global.flood_level == 0 and Global.wave_level >= 1:
		Global.flood_level +=1
		levelscn.flood()
		for i in list:
			i.flood()
	elif Global.flood_level == 1 and Global.wave_level >= 3:
		Global.flood_level +=1
		levelscn.flood()
		for i in list:
			i.flood()
	elif Global.flood_level == 2 and Global.wave_level >= 5:
		Global.flood_level +=1
		levelscn.flood()
		for i in list:
			i.flood()

## Beschädigt und merkt sich das Gebäude.
func _on_body_entered(body: Node2D) -> void:
	body.take_damage(damage, "flood")
	list.append(body)
