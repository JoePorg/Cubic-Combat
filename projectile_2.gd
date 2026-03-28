extends CharacterBody3D

var forward_direction
var mat
var mat_new
var started = false
var explosion = preload("res://particle_explosion_1.tscn")

func _ready():
	Global.weapon = 1
	global_position.y = Global.boss_height
	forward_direction = -global_transform.basis.z
	if Global.boss_attack == 1:
		look_at(Global.player_loc)
	
	mat = $MeshInstance3D.get_active_material(0)
	mat_new = mat.duplicate(true)
	$MeshInstance3D.set_surface_override_material(0, mat_new)
	mat_new.albedo_color = Color(1, 1, 1)
	mat_new.emission.r = 1
	mat_new.emission.g = 1
	mat_new.emission.b = 1
	
	global_position.y = 5
	
	$Timer.start()



func _physics_process(delta):
	
	
	forward_direction = -global_transform.basis.z
	if started == true:
		
		if Global.boss_attack == 1:
			velocity = forward_direction * 70
		if Global.boss_attack == 2:
			velocity = forward_direction * -70
	else: global_position.y = Global.boss_height
	
	
	var color = mat_new.albedo_color
	color.g -= .05
	mat_new.albedo_color = color
	mat_new.emission.g -= .05
	mat_new.emission.b -= .05
	
	if is_on_floor():
		explode()
	if is_on_wall():
		explode()
	if is_on_ceiling():
		explode()
	
	
	move_and_slide()


func _on_hit_box_area_entered(area: Area3D) -> void:
	Global.player_health -= 12
	explode()



func explode():
	var explosion2 = explosion.instantiate()
	get_tree().current_scene.add_child(explosion2)
	explosion2.global_position =$MeshInstance3D.global_position
	queue_free()


func _on_timer_timeout() -> void:
	started = true
	if Global.boss_attack == 1:
		look_at(Global.player_loc)
		rotation.x += randf_range(-.1, .1)
	if Global.boss_attack == 2:
		rotation.x += randf_range(0, .4)
	rotation.y += randf_range(-.1, .1)
	rotation.z += randf_range(-.1, .1)
	$Timer.paused = true
# HAHAHAHAHAHHAHAHAHAHHAHAHAHAHHAHAHHAHHAHA FUNNY NUMBER
