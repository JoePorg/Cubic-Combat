extends Node3D

var current_pos
func _ready():
	current_pos = position
	$AudioStreamPlayer3D.play()
	$Timer.start()
	randomize()
	$Timer2.start()

func _process(delta):
	
	global_position.y = 5
	
	$MeshInstance3D/Sprite3D.modulate.a -= .05

func _on_gpu_particles_3d_finished() -> void:
	queue_free()

func _on_timer_timeout() -> void:
	$MeshInstance3D.visible = false
	$GPUParticles3D.restart()


func _on_timer_2_timeout() -> void:
	var randX = randf_range(-0.3, .3)
	var randY = randf_range(-0.3, .3)
	var randZ = randf_range(-0.3, .3)
	var randV = Vector3(randX, randY, randZ)
	$MeshInstance3D.position = current_pos + randV
