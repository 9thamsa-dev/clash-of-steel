extends Node2D

var timer_start = false
var timer_end = true
var timer_running = false
var timer_runtime = 3
var boss_timer_running = false
var boss_timer_runtime = 3

var healing_start = false

var player_damage = 1

func _process(delta: float) -> void:
	if timer_start == true:
		timer_end = false
		timer_running = true
		await  get_tree().create_timer(timer_runtime).timeout #-> void#get_tree().create_timer(timer_runtime).timeout
		timer_running = false
		boss_timer_running = true
		await get_tree().create_timer(boss_timer_runtime).timeout
		boss_timer_running = false
		timer_end = true
		timer_start = false
	

		
	
	
