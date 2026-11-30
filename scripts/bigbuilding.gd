extends StaticBody2D

var hp = 1200
var mancount = 20
var destroyed := false
var disasters = ["tornado", "earthquake", "lightning", "flood"]
var multipliers = [.5, .5, 2, 2]
var local_scale = Vector2(.6,.6)
signal destroyed_building
@onready var f1 = $Flooding_1
@onready var f2 = $Flooding_2
@onready var f3 = $Flooding_3
@onready var b1 = $Broken2Flooded1
@onready var b2 = $Broken2Flooded2
@onready var b3 = $Broken2Flooded3
@onready var sfx = $AudioStreamPlayer
var counter = 1

func _ready() -> void:
	$Broken2.hide()

func take_damage(damage, type):
	if destroyed:
		return
	damage_effect()
	for i in disasters:
		if i == type:
			hp = hp - damage * multipliers[disasters.find(i)]
			print(hp)
			Global.coins += damage

	if hp <= 0:
		destroyed = true
		$Building2.hide()
		$CollisionPolygon2D.queue_free()
		$Broken2.show()
		destroyed_building.emit()
		sfx.play()

func damage_effect() -> void:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(self, "scale", local_scale * 1.15, 0.05).from(local_scale)
	tween.tween_property(self, "scale", local_scale, 0.05).from(local_scale * 1.15)
	
func flood():
	if Global.flood_level == 1 and counter == 1:
		f1.visible = true
		b1.visible = true
		counter += 1
	if Global.flood_level == 2 and counter == 2:
		f2.visible = true
		b2.visible = true
		counter += 1
	if Global.flood_level == 3 and counter == 3:
		f3.visible = true
		b3.visible = true
		counter += 1
 
