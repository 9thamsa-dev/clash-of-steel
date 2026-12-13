extends CharacterBody2D
class_name boss

var speed = 300.0
var direction = Vector2.LEFT
var health = 30
var damage_to_player = randi_range(1, 3)
var is_attacking = false

func _physics_process(delta: float) -> void:
	position = speed * direction * delta
	global_position = Vector2(650, 200)
	if game.boss_timer_running == true and game.timer_start == true and is_attacking == false:
		is_attacking = true
		position.x = 550
		await get_tree().create_timer(0.2).timeout
		position.x = 650
		await get_tree().create_timer(0.5).timeout
		is_attacking = false
		

func get_damaged(value) -> void:
	health -= value
	if health <= 0:
		health = 0
	if health == 0:
		get_tree().change_scene_to_file("res://win_screen.tscn")
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player" and game.boss_timer_running == true:
		body.get_damaged(damage_to_player)
		$boss_bar.value = health
		
