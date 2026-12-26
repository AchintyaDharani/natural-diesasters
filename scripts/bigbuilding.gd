extends StaticBody2D
## Grosses Gebäude.

var hp = 1200
var mancount = 20
var destroyed = false
var disasters = ["tornado", "earthquake", "lightning", "flood"]
var multipliers = [.5, .5, 2, 2]
var local_scale = Vector2(.6,.6)
signal destroyed_building
@onready var hitbox = $CollisionPolygon2D
@onready var brokenb = $Broken2
@onready var building = $Building2
@onready var f1 = $Flooding_1
@onready var f2 = $Flooding_2
@onready var f3 = $Flooding_3
@onready var b1 = $Broken2Flooded1
@onready var b2 = $Broken2Flooded2
@onready var b3 = $Broken2Flooded3
@onready var sfx = $AudioStreamPlayer
@onready var intact_sprites = [building, f1, f2, f3]
@onready var broken_sprites = [brokenb, b1, b2, b3]

## Zeigt den passenden Sprite an.
func _ready() -> void:
	update_visuals()

## Zieht Schaden (mit Faktor je Katastrophe) ab, gibt Münzen und zerstört das Gebäude bei 0 HP.
func take_damage(damage, type):
	if destroyed:
		return
	damage_effect()
	for i in disasters:
		if i == type:
			hp = hp - damage * multipliers[disasters.find(i)]
			Global.coins += damage

	if hp <= 0:
		set_collision_layer_value(1, false)
		destroyed = true
		update_visuals()
		destroyed_building.emit()
		sfx.play()


## Kurzes Aufpoppen bei einem Treffer.
func damage_effect() -> void:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(self, "scale", local_scale * 1.15, 0.05).from(local_scale)
	tween.tween_property(self, "scale", local_scale, 0.05).from(local_scale * 1.15)
	
## Aktualisiert den Sprite nach steigendem Wasser.
func flood():
	update_visuals()


## Zeigt den Sprite je nach Zustand (ganz/kaputt) und Wasserstand.
func update_visuals():
	var level = clampi(Global.flood_level, 0, 3)
	var show_set = broken_sprites if destroyed else intact_sprites
	var hide_set = intact_sprites if destroyed else broken_sprites
	for s in hide_set:
		s.hide()
	for i in show_set.size():
		show_set[i].visible = (i == level)
		
