extends Label

func _ready() -> void:
	visible = false



func _process(delta) -> void:
	text = str(Global.player_health)
