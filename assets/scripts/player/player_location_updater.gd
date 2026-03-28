extends Node3D


func _physics_process(delta) -> void:
	Global.player_loc = global_transform.origin
