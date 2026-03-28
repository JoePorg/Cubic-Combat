extends CharacterBody3D

var health = 1
var death_effect = preload("res://idol_death_effect.tscn")

func _ready():
	health = 1
	$MeshInstance3D2.visible = true
	$Timer.start()


func damaged(amount):
	health -= 1

func _physics_process(delta: float) -> void:
	
	if health <= 0:
		var death_effect2 = death_effect.instantiate()
		get_tree().current_scene.add_child(death_effect2)
		death_effect2.global_position = global_position
		Global.shield_health -= 1
		queue_free()


func _on_timer_timeout() -> void:
	$MeshInstance3D2.visible = false
