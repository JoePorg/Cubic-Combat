extends Node3D


func _ready():
	$GPUParticles3D.restart()
	$GPUParticles3D2.restart()
	$AudioStreamPlayer3D.play()




func _on_gpu_particles_3d_finished() -> void:
	queue_free()
