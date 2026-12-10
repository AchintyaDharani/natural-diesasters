extends Control

@onready var back = $"Top Right/HBoxContainer/Back"



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		back.pressed.emit()

func self_destruct():
	self.queue_free()
