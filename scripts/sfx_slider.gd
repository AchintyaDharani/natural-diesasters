extends HSlider
## Lautstärkeregler für Soundeffekte.

@onready var index = AudioServer.get_bus_index("sfx")

## Zeigt die aktuelle Lautstärke.
func _ready() -> void:
	self.value = db_to_linear(AudioServer.get_bus_volume_db(index))


## Setzt die Lautstärke.
func _on_value_changed(values: float) -> void:
	AudioServer.set_bus_volume_db(index, linear_to_db(values))


## Spielt einen Testton ab.
func _on_drag_ended(_value_changed: bool) -> void:
	BgMusic.get_child(0).play()
