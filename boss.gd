extends CharacterBody3D

var can_be_damaged = false
var attack = 0
var started = false
var rotate_speed = 0
var shield = 0
var gleamer = preload("res://idol.tscn")
var die = preload("res://boss_death_animation.tscn")
var gleamspawn = false
var children = preload("res://enemy_1.tscn")



func _ready():
	can_be_damaged = false
	Global.boss_health = 300
	$"Hit Mesh".visible = false
	$"Boss Bar2".visible = false
	$"Boss Bar3".visible =false
	$Shield.visible = false
	randomize()
	$"Attack Cooldown".start()
	attack = 0
	started = false
	shield = 0
	Global.shield_health = 4
	Global.boss_phase = 1
	$"Attack 1 Duration".wait_time = 5
	$"Attack 2 Duration".wait_time = 7
	$"Attack Cooldown".wait_time = 2
	gleamspawn = false




func _physics_process(delta):
	Global.boss_attack = attack
	
	if Global.boss_health <= 0:
		var die2 = die.instantiate()
		get_tree().current_scene.add_child(die2)
		die2.global_transform = global_transform
		$"../Boss Theme".stop()
		queue_free()
	
	if not started and attack == 2:
		attack = 0
	
	if attack == 0 or attack == 1:
		var local_pos = to_local(Global.player_transform)
		local_pos.y = 0
		
		var angle = atan2(local_pos.x, local_pos.z)
		rotation.y += angle
	
	if attack == 1 and started and global_position.y < 22:
		global_position.y = lerp(global_position.y, 22.0, 3.0 * delta)
	
	if attack == 2 and started and global_position.y > 12:
		global_position.y = lerp(global_position.y, 12.0, 3.0 * delta)
	
	
	
	if attack == 1:
		$"Boss Projectile Spawner/Projectile Interval".wait_time = .1
	if rotate_speed > 7:
		rotate_speed = 7
	if attack == 2:
		if $"Boss Projectile Spawner/Projectile Interval".wait_time > .02:
			$"Boss Projectile Spawner/Projectile Interval".wait_time -= .1 * delta
		rotate_speed += 1 * delta
		global_rotation.y -= rotate_speed * delta
	if attack == 100:
		rotate_speed = move_toward(rotate_speed, 0.0, 3 * delta)
		global_rotation.y -= rotate_speed * delta
	
	
	if Global.boss_health <= 200 and shield == 0:
		Global.shield_health = 4
		shield = 1
		_shield()
		
	if Global.boss_health <= 100 and gleamspawn == false:
		gleamspawn = true
		print(gleamspawn)
		var children1 = children.instantiate()
		get_tree().current_scene.add_child(children1)
		children1.global_position.x = 25
		children1.global_position.z = 25
		var children2 = children.instantiate()
		get_tree().current_scene.add_child(children2)
		children2.global_position.x = 25
		children2.global_position.z = -25
		var children3 = children.instantiate()
		get_tree().current_scene.add_child(children3)
		children3.global_position.x = -25
		children3.global_position.z = 25
		var children4 = children.instantiate()
		get_tree().current_scene.add_child(children4)
		children4.global_position.x = -25
		children4.global_position.z = -25

	if Global.boss_health <= 100 and shield == 2:
		Global.shield_health = 4
		shield = 3
		_shield()
	
	
	
	
	
	if Global.shield_health == 0 and shield == 1:
		can_be_damaged = true
		$"Boss Bar3".visible = false
		shield = 2
		$Shield.visible = false
	
	if Global.shield_health == 0 and shield == 3:
		can_be_damaged = true
		$"Boss Bar3".visible = false
		shield = 4
		$Shield.visible = false
	
	
	
	if Global.boss_phase == 2:
		$"Attack 1 Duration".wait_time = 3
		$"Attack 2 Duration".wait_time = 10
		$"Attack Cooldown".wait_time = 1
	
	if Global.boss_phase == 3:
		$"Attack 1 Duration".wait_time = 3
		$"Attack 2 Duration".wait_time = 13
		$"Attack Cooldown".wait_time = .2
	
	
	Global.boss_height = global_position.y
	$"Attack Sound".volume_linear = .7










func damaged(amount):
	if can_be_damaged == true:
		Global.boss_health -= amount
		$"Hit Mesh".visible = true
		$"Boss Bar2".visible =true
		
		$"Hit Mesh Timer".start()
		


func _on_start_timer_timeout() -> void:
	can_be_damaged = true
	started = true
	$"First Cooldown".start()


func _on_hit_mesh_timer_timeout() -> void:
	$"Hit Mesh".visible = false
	$"Boss Bar2".visible = false


func _on_first_cooldown_timeout() -> void:
	attack = 1
	$"Attack 1 Duration".start()
	$"Attack Sound".play()


func _on_attack_1_duration_timeout() -> void:
	
	attack = 0
	$"Attack Cooldown".start()


func _on_attack_cooldown_timeout() -> void:
	
	attack = randi_range(1, 2)
	if attack == 1:
		$"Attack 1 Duration".start()
		$"Attack Sound".volume_linear = 2
		$"Attack Sound".play()
	
	if attack == 2:
		attack_2()



func attack_2():
	$"Attack 2 Duration".start()
	rotate_speed = 0
	$"Boss Projectile Spawner/Projectile Interval".wait_time = .3
	$"Attack Sound".play()


func _on_attack_2_duration_timeout() -> void:
	attack = 100
	$"Attack 2 Winddown".start()


func _on_attack_2_winddown_timeout() -> void:
	attack = 0
	$"Attack Cooldown".start()

func _shield():
	Global.boss_phase += 1
	Global.shield_health = 4
	can_be_damaged = false
	$"Boss Bar3".visible = true
	$"Shield Sound".play()
	$"../Idol Spawner"._shield2()
	$Shield.visible = true
