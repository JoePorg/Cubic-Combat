extends OmniLight3D


func _ready():
	$"../../../RayCast3D".fire.connect(fired)
	light_energy = 0
	$"../FlareLight2".light_energy = 0
	$"../FlareLight3".light_energy = 0
	$"../../../FlareLightMainScene".light_energy = 0


func _process(delta):
	light_energy -= 20 * delta
	if light_energy < 0:
		light_energy = 0
	
	$"../FlareLight2".light_energy -= 20 * delta
	if $"../FlareLight2".light_energy < 0:
		$"../FlareLight2".light_energy = 0
	
	$"../FlareLight3".light_energy -= 20 * delta
	if $"../FlareLight3".light_energy < 0:
		$"../FlareLight3".light_energy = 0
	
	$"../../../FlareLightMainScene".light_energy -= 10 * delta
	if $"../../../FlareLightMainScene".light_energy < 0:
		$"../../../FlareLightMainScene".light_energy = 0

func fired():
	$"../../../RayCast3D/AudioStreamPlayer".volume_linear = .1
	$"../../../RayCast3D/AudioStreamPlayer".play()
	light_energy = 2
	$"../FlareLight2".light_energy = 2
	$"../FlareLight3".light_energy = 2
	$"../../../FlareLightMainScene".light_energy = 2
