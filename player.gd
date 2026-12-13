extends CharacterBody2D
class_name player

var speed = 300
var direction = Vector2.RIGHT
var health = 30
var max_health = 30

var damage_to_boss = game.player_damage

func _physics_process(delta: float) -> void:
	
	$AnimatedSprite2D.play("default")
	position = speed * direction * delta
	global_position = Vector2(500, 200)
	
	if health > max_health:
		health = max_health
	
	if Input.is_action_just_pressed("z") and game.timer_running == true:
		position.x = 600
		$AnimatedSprite2D.play("slice")
		await get_tree().create_timer(1).timeout
		position.x = 500
		#get_tree().create_timer(0.2).timeout
		#global_position = Vector2(400, 200)
		
	
	if game.healing_start == true:
		health += randi_range(2, 3)
		await get_tree().create_timer(3).timeout
		game.healing_start = false


func get_damaged(value) -> void:
	health -= value
	if health <= 0:
		health = 0
	if health == 0:
		get_tree().change_scene_to_file("res://death_screen.tscn")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "boss" and game.timer_running == true:
		body.get_damaged(damage_to_boss)
		$player_bar.value = health
