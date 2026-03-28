extends CharacterBody3D

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

var target_pos: Vector3
var has_target: bool = false
var health = 10
@export var SPEED:float= 7

@onready var retarget_timer = $Retarget_Timer

func _ready() -> void:
	has_target = true
	
	target_pos = Global.player_loc
	retarget_timer.start()
	



func _physics_process(delta: float) -> void:
	return
	
	if health <= 0:
		queue_free()
	
	# PHYSICS
	if not is_on_floor():
		velocity += get_gravity() * delta
		has_target = false
	else:
		has_target = true
	
	
	# NAV AI
	if has_target:
		nav_agent.target_position = target_pos
		var next_path_pos := nav_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_pos)
		velocity = direction * SPEED
		
		if nav_agent.is_navigation_finished():
			
			velocity = Vector3.ZERO
			
		## Rotates towards movement
		var ROTATION_SPEED = 4
		var target_rotation := direction.signed_angle_to(Vector3.MODEL_FRONT, Vector3.DOWN)
		if abs(target_rotation - rotation.y) > deg_to_rad(60):
			ROTATION_SPEED = 4 + ((target_rotation - rotation.y)  / 5)
		rotation.y = lerp_angle(rotation.y, target_rotation, delta * ROTATION_SPEED)
	
	
	
	target_pos = Global.player_loc
	move_and_slide()





func _on_retarget_timer_timeout() -> void:
	retarget_timer.start()
	target_pos = Global.player_loc

## Attack

func damaged(amount):
	health -= amount
