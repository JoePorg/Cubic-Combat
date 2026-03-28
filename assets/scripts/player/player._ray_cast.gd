extends RayCast3D

var hit_enemy
var cooldown = false
signal fire

func _ready():
	pass



func _physics_process(delta):
	if Input.is_action_just_pressed("Fire") and Global.weapon == 1:
		if not cooldown:
			fire.emit()
			cooldown = true
			if $"../SubViewport2/Gun/Cubic Combat Pistol Joined Armature/AnimationPlayer".is_playing():
				$"../SubViewport2/Gun/Cubic Combat Pistol Joined Armature/AnimationPlayer".stop()
			$"../SubViewport2/Gun/Cubic Combat Pistol Joined Armature/AnimationPlayer".play("ArmatureAction")
			$ShootCooldown.start()
			if is_colliding():
				hit_enemy = get_collider()
				if hit_enemy is CharacterBody3D:
					hit_enemy.damaged(5)
			# print("colliding")


func _on_shoot_cooldown_timeout() -> void:
	cooldown = false
