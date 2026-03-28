class_name PlayerController extends CharacterBody3D

@export var debug : bool = false
@export_category("References")
@export var camera : CameraController

var _input_dir : Vector2 = Vector2.ZERO
var _movement_velocity : Vector3 = Vector3.ZERO
var speed : float = 10
var max_speed = 30
var min_speed = 10
var acceleration = 15
var deceleration = 15
var sprint_acceleration = 5
var down_acceleration = 1




func _physics_process(delta: float) -> void:
	
	Global.player_transform = global_transform.origin
	if Global.weapon == 0:
		$CameraController/SubViewport2/Gun.visible = false
	
	if Global.weapon == 1:
		$CameraController/SubViewport2/Gun.visible = true
		
	if not is_on_floor():
		velocity += get_gravity() * down_acceleration * delta
	
	
	_input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var current_velocity = Vector2(_movement_velocity.x, _movement_velocity.z)
	var direction = (transform.basis * Vector3(_input_dir.x, 0 , _input_dir.y)).normalized()
	
	if direction:
		current_velocity = lerp(current_velocity, Vector2(direction.x, direction.z) * speed, acceleration * delta)
	else:
		current_velocity = current_velocity.move_toward(Vector2.ZERO, deceleration * delta)
	
	_movement_velocity = Vector3(current_velocity.x, velocity.y, current_velocity.y)
	
	velocity = _movement_velocity
	
	# New original code
	
	
	if is_on_floor():
		Global.player_slamming = false
		
		if Input.is_action_just_pressed("jump"):
			velocity.y += 10
		if Input.is_action_pressed("sprint"):
			speed = move_toward(speed, max_speed, sprint_acceleration)
		
		deceleration = 1.2 * speed
		acceleration = 15
		down_acceleration = 1
	else:
		deceleration = 1
		acceleration = 1.2
		speed = 5
		if velocity.y < 0 and down_acceleration < 8 and speed < 3:
			down_acceleration += 1 * delta
	
	if is_on_wall():
		if Input.is_action_just_pressed("jump"):
			velocity.y += 10
	
	
	
	
	
	if not Input.is_action_pressed("sprint"):
		speed = move_toward(speed, min_speed, sprint_acceleration)
	
	if Input.is_action_just_pressed("crouch") and not is_on_floor():
		if velocity.y > -30:
			velocity.y = -30
			Global.player_slamming = true
	
	move_and_slide()



func update_rotation(rotation_input) -> void:
	global_transform.basis = Basis.from_euler(rotation_input)
