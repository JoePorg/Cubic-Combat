extends Node3D


func _ready():
	$GPUParticles3D.restart()

func _process(delta):
	global_position.y = 5

func _on_gpu_particles_3d_finished() -> void:
	queue_free()
