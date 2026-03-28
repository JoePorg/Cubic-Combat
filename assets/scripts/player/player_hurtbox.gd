extends Area3D

var health := 100

func _onready():
	Global.player_damaged.connect(take_damage)

func take_damage(damage: int):
	damage = Global.player_damaged()
	health -= damage
	
	health = clamp(health, 0, 100)
	Global.player_health = health
