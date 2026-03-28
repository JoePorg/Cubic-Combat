extends Node3D

func _ready():
	$GPUParticles3D.restart()
	$AudioStreamPlayer3D.play()
	$Timer.start()





func _on_timer_timeout() -> void:
	queue_free()
