extends Node3D

var projectile = preload("res://projectile_2.tscn")
func _ready():
	pass




func _on_projectile_interval_timeout() -> void:
	if $"..".attack == 1 or $"..".attack == 2:
		var projectile2 = projectile.instantiate()
		get_tree().current_scene.add_child(projectile2)
		projectile2.global_transform = global_transform
		$Shoot.play()
	$"Projectile Interval".start()


func _on_first_cooldown_timeout() -> void:
	$"Projectile Interval".start()
