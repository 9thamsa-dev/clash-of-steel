extends Area2D
class_name slider_hitbox

func _process(delta: float) -> void:
	global_position = Vector2(575, 350)
	if Input.is_action_pressed("z") and game.timer_running == true:
		scale += Vector2(0.1, 0.1)
		await get_tree().create_timer(0.1).timeout
		scale = Vector2(1, 1)
		

func _on_area_entered(area: Area2D) -> void:
	if area is damage_x1:
		game.player_damage *= 2
		#await get_tree().create_timer(1)
		#game.player_damage *= 1
	if area is damage_x2:
		game.player_damage *= 4
		#await get_tree().create_timer(1)
		#game.player_damage *= 1
