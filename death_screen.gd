extends Node2D


func _physics_process(delta):
	if Input.is_action_just_pressed("restart"):
		get_tree().change_scene_to_file("res://levels/test_level_2.tscn")
