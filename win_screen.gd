extends Control

func _on_button_pressed() -> void:
	game.restarted = true
	get_tree().change_scene_to_file("res://game.tscn")
