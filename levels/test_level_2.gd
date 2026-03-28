extends Node3D

@onready var gleamer = preload("res://enemy_1.tscn")

var fuck = 0
var fuck2 = 0
var boss_scene = preload("res://BOSS_level.tscn")
func _ready():
	$SpotLight3D.visible = false
	Global.player_health = 100
	Global.weapon = 0
	Global.in_combat = false
	Global.enemies_defeated = 0
	fuck = 0
	fuck2 = 0
	Global.boss_phase = 0

func _physics_process(delta):
	if Global.player_health <= 0:
		get_tree().change_scene_to_file("res://death_screen.tscn")

func _process(delta):
	if Global.enemies_defeated >= 4:
		$SpotLight3D.light_energy -= 50 * delta
		if fuck == 0:
			var tween1 = create_tween()
			tween1.tween_property($"Layer 1", "volume_db", -80, 20.0)
			var tween2 = create_tween()
			tween2.tween_property($"Layer 2", "volume_db", -80, 10.0)
			fuck = 1
		if $SpotLight3D.light_energy <= 0 and fuck2 == 0:
			# SWAP TO NEW SCENE HERE
			$"Next Level Timer".start()
			fuck2 = 1
	



func _on_gun_pickup_area_entered(area: Area3D) -> void:
	if Global.in_combat == false:
		
		Global.weapon = 1
		# spawn dem gleamers
		var gleamer1 = gleamer.instantiate()
		add_child(gleamer1)
		gleamer1.global_position.x = 25
		gleamer1.global_position.z = 25
		var gleamer2 = gleamer.instantiate()
		add_child(gleamer2)
		gleamer2.global_position.x = 25
		gleamer2.global_position.z = -25
		var gleamer3 = gleamer.instantiate()
		add_child(gleamer3)
		gleamer3.global_position.x = -25
		gleamer3.global_position.z = -25
		var gleamer4 = gleamer.instantiate()
		add_child(gleamer4)
		gleamer4.global_position.x = -25
		gleamer4.global_position.z = 25
		
		
		$"Gun Pickup".visible = false
		$SpotLight3D.visible = true
		$"Gun Light".visible = false
		$GunUnderLight.visible = false
		Global.in_combat = true
		$"Layer 1".play()
		$"Layer 2".play()
	$"Layer 1".volume_linear = .3
	$"Layer 2".volume_linear = .3


func _on_layer_1_finished() -> void:
	$"Layer 1".play()
	$"Layer 2".play()


func _on_next_level_timer_timeout() -> void:
	get_tree().change_scene_to_packed(boss_scene)
