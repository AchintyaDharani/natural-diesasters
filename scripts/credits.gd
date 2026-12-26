extends Control
## Credits-Fenster.

@onready var back = $"Top Right/HBoxContainer/Back"



# Called every frame. 'delta' is the elapsed time since the previous frame.
## Esc löst den Zurück-Button aus.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		back.pressed.emit()

## Schliesst die Credits.
func self_destruct():
	self.queue_free()
