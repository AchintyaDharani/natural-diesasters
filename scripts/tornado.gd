extends CharacterBody2D
## Tornado: bewegt sich, prallt ab und beschädigt Gebäude.


var speed = 300.0
var damage = 5
var rng = RandomNumberGenerator.new()
@onready var nullvector = Vector2(0, 0)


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
			damage = 8
		1:
			damage = 16
		2: 
			damage = 20
		3:
			damage = 26
		4:
			damage = 32
		5:
			damage = 45

## Grösse je Stufe; bleibt bis zur Aktivierung inaktiv.
func _ready():
	match Global.tornado_level:
		0:
			self.scale = Vector2(.2, .2) 
		1:
			self.scale = Vector2(.4, .4)
		2: 
			self.scale = Vector2(.5, .5)
		3:
			self.scale = Vector2(.6, .6)
		4:
			self.scale = Vector2(.7, .7)
		5:
			self.scale = Vector2(.8, .8)
			
	velocity = nullvector.normalized() * speed
	process_mode = PROCESS_MODE_DISABLED
	


## Bewegung mit Abprallen.
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())


## Übernimmt die aktuelle Stufe.
func _process(_delta: float) -> void:
	level = Global.tornado_level

## Setzt die Flugrichtung (zufällig, falls keine gewählt).
func update_direction(direction):
	if direction == nullvector:
		var n1 = rng.randf_range(-1,1)
		var n2 = rng.randf_range(-1,1)
		direction = Vector2(n1,n2) 
	velocity = direction.normalized() * speed


## Beschädigt das Gebäude; durch zerstörte wird hindurchgeflogen.
func _on_area_2d_body_entered(body) -> void:
	body.take_damage(damage, "tornado")
	if body.destroyed:
		add_collision_exception_with(body)
## Startet den Tornado.
func activate():
	process_mode = PROCESS_MODE_INHERIT


## Entfernt den Tornado nach Ablauf.
func _on_timer_timeout() -> void:
	self.queue_free()
