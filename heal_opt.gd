extends Button

func _process(delta: float) -> void:
	global_position = Vector2(590, 450)
	if game.healing_start == false:
		$".".disabled = false

func _on_pressed() -> void:
	game.healing_start = true
	$".".disabled = true
