extends ProgressBar


@onready var timer = $Timer
@onready var damage_bar = $"Damage Bar"
var abc = 100

var health = 0 : set = _set_health
var damage_target = 100
func _ready():
	init_health(100)



func _set_health(new_health):
	var prev_health = health
	health = min(max_value, new_health)
	value = health
	
	if health <= 0:
		queue_free()
	
	if health < prev_health:
		timer.start()
	else:
		damage_bar.value = health
func init_health(_health):
	health = _health
	max_value = health
	value = health
	damage_bar.max_value = health
	damage_bar.value = health

func _on_timer_timeout() -> void:
	damage_target = health

func _player_health_change():
	health = Global.player_health


func _process(delta) -> void:
	if Global.player_health < abc:
		abc = Global.player_health
		health = abc
	damage_bar.value = move_toward(damage_bar.value, damage_target, 2)
