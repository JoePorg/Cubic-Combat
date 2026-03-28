extends Node3D

var gleamer = preload("res://idol.tscn")
var rot_speed = 0.0


func _physics_process(delta):
	
	if Global.boss_attack == 2:
		rot_speed = lerp(rot_speed, 3.0, 3.0 * delta)
	else:
		rot_speed = lerp(rot_speed, 1.0, 3.0 * delta)
	
	rotation.y += rot_speed * delta



func _shield2():
	var gleamer1 = gleamer.instantiate()
	add_child(gleamer1)
	gleamer1.global_position.x = 15
	gleamer1.global_position.z = 15
	var gleamer2 = gleamer.instantiate()
	add_child(gleamer2)
	gleamer2.global_position.x = 15
	gleamer2.global_position.z = -15
	var gleamer3 = gleamer.instantiate()
	add_child(gleamer3)
	gleamer3.global_position.x = -15
	gleamer3.global_position.z = -15
	var gleamer4 = gleamer.instantiate()
	add_child(gleamer4)
	gleamer4.global_position.x = -15
	gleamer4.global_position.z = 15
