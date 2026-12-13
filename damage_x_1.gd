extends Area2D
class_name damage_x1

var speed = 300
var direction = Vector2.RIGHT

func _process(delta: float) -> void:
		
	if game.timer_running == true:
		position += speed * direction * delta
	else:
		global_position = Vector2(-30, 350)
	
