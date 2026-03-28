extends Node3D

var started = false
var rot_speed = 0
var over = false


func _ready():
	$Start.start()
	started = false
	$"Hit Mesh".visible = false
	rot_speed = 0
	over = false
	$ColorRect.modulate.a = 0
	$"../FirstSound".play()


func _on_start_timeout() -> void:
	started = true
	$"Hit Mesh".visible =true
	$Timer2.start()
	$Timer3.start()
	$"../Charging".play()


func _on_timer_2_timeout() -> void:
	$Timer.start()
	$"Hit Mesh".visible = false


func _on_timer_timeout() -> void:
	if not over:
		$"Hit Mesh".visible = true
	$Timer2.start()


func _physics_process(delta):
	
	if started:
		rot_speed = rot_speed * 1.001 + 0.015
		#if rot_speed > 15:
			#rot_speed = 15
		global_rotation.y -= rot_speed * delta
	
		global_position.y = move_toward(global_position.y, 35.0, 4 * delta)
	
	if over == true:
		$MeshInstance3D.visible = false
		$Sprite3D.visible = false
		$"Hit Mesh".visible = false
	if $ColorRect.modulate.a > 0:
		$ColorRect.modulate.a -= .2 * delta


func _on_timer_3_timeout() -> void:
	$ColorRect.modulate.a = .5
	over = true
	$"../GPUParticles3D".restart()
	$"../Explode".play()
	$"../Charging".stop()


func _on_gpu_particles_3d_finished() -> void:
	$Timer4.start()


func _on_timer_4_timeout() -> void:
	get_tree().change_scene_to_file("res://win_screen.tscn")
	queue_free()
