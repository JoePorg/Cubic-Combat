extends Node3D

var flash = preload("res://muzzle_flash_effect.tscn")

func _onready():
	$"../../../../../../../RayCast3D".fire.connect(fired)




func fired():
	var flash2 = flash.instantiate()
	add_child(flash2)
	print("niggaballs")
