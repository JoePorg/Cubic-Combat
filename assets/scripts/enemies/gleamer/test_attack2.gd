extends Area3D

@export var damage := 5
var player_entered = false
var activateable = true

func _attack():
	Global.player_damage.emit(damage)



func _on_attack_range_detect_area_entered(area: Area3D) -> void:
	player_entered = true
	print("entered")


func _on_attack_range_detect_area_exited(area: Area3D) -> void:
	player_entered = false
	print("exited")

func _physics_process(delta):
	if $".".has_overlapping_areas():
		if activateable == true:
			$"../Telegraph".start()
			activateable = false
			$"../Attack Timer".start()
		



func _on_attack_timer_timeout() -> void:
	activateable = true


func _on_telegraph_timeout() -> void:
	if $".".has_overlapping_areas() == true:
		Global.player_health -= 5
	$"../Attack Timer".start()
