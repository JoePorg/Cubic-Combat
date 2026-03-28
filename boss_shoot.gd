extends AudioStreamPlayer


func _ready():
	print("ball")
	play()




func _on_finished() -> void:
	queue_free()
