extends Label
## Münzanzeige.


## Zeigt den Münzstand.
func _process(_delta: float) -> void:
	text = str(Global.coins)
