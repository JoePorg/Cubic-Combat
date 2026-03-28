extends Node3D




func _ready():
	$"Red Light".visible = false
	$"BOSS/Boss Bar".visible = false
	$"Boss Theme".volume_linear = .3
	$"Boss Theme".play()
	$"Start Timer".start()
	Global.player_health = 100
	$"Boss Theme".volume_linear = .3


func _physics_process(delta):
	if Global.player_health <= 0:
		get_tree().change_scene_to_file("res://death_screen.tscn")



func _on_start_timer_timeout() -> void:
	$"Red Light".visible = true
	$"BOSS/Boss Bar".visible = true


func _on_boss_theme_finished() -> void:
	$"Boss Theme".play()
