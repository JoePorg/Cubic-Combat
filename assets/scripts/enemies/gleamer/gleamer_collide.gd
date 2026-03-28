extends CollisionShape3D


func _physics_process(delta):
	global_position = $"../MeshInstance3D".global_position
