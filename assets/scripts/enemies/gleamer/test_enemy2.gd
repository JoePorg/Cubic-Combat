extends CharacterBody3D

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
var projectile = preload("res://projectile_1.tscn")
var death_effect = preload("res://levels/gleamer_death_effect.tscn")
var hit_particle = preload("res://gleamer_hit_effect.tscn")
var target_pos: Vector3
var has_target: bool = true
var health = 15
var shooting = false
var random_time = randf_range(1.7, 3.5)
var enraged = false

@export var SPEED:float= 7

@onready var retarget_timer = $Retarget_Timer

var see_player = true


func _ready() -> void:
	has_target = true
	
	target_pos = Global.player_loc
	retarget_timer.start()
	randomize()
	
	if Global.boss_phase >= 2:
		health = 1




func _physics_process(delta: float) -> void:
	if Global.boss_phase >= 2:
		random_time = randf_range(.5, 1.5)
	else:
		random_time = randf_range(.5, 2.5)
	
	if health <= 0:
		var death_effect2 = death_effect.instantiate()
		get_tree().current_scene.add_child(death_effect2)
		death_effect2.global_position = global_position
		Global.enemies_defeated += 1
		queue_free()
	
	# PHYSICS
	
	
	
	
	# NAV AI
	$RayCast3D.target_position = to_local(Global.player_loc)
	$RayCast3D.force_raycast_update()
	if $RayCast3D.is_colliding():
		
		var collide = $RayCast3D.get_collider()
		if not collide.get_class() == "CharacterBody3D":
			
			see_player = false
		else:
			see_player = true
	
	if not see_player:
		nav_agent.target_position = target_pos
		var next_path_pos := nav_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_pos)
		
		velocity = direction * SPEED
		
		if nav_agent.is_navigation_finished():
			
			velocity = Vector3.ZERO
		
		
	if see_player and not shooting:
		shooting = true
		$"Attack Timer".wait_time = random_time
		$"Attack Timer".start()
	
			
			
			
		## Rotates towards movement
		
	
	
	
	
	
	if not see_player:
		target_pos = Global.player_loc
	else:
		velocity.x = move_toward(velocity.x, 0, 3 * delta)
		velocity.z = move_toward(velocity.z, 0, 3 * delta)
	move_and_slide()



func _shoot():
	var projectile2 = projectile.instantiate()
	get_tree().current_scene.add_child(projectile2)
	projectile2.global_transform = global_transform
	$"Gleamer Shoot".play()



## Attack

func damaged(amount):
	health -= amount
	if Global.player_slamming == true:
		health -= 10
	if health > 0:
		$"Gleamer Hit".play()
	var hit_effect2 = hit_particle.instantiate()
	get_tree().current_scene.add_child(hit_effect2)
	hit_effect2.global_position = global_position
	

func _on_attack_timer_timeout() -> void:
	_shoot()
	shooting = false
