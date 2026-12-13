extends Button

func _on_pressed() -> void:
	game.timer_start = true
	$".".disabled = true
	

func _process(delta: float) -> void:
	global_position = Vector2(300, 450)
	if game.timer_start == false: #and game.timer_end == true:
		await get_tree().create_timer(3).timeout
		$".".disabled = false
	
