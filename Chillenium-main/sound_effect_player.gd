extends AudioStreamPlayer2D
class_name SoundEffectPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	finished.connect(die)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func die():
	print("dead")
	queue_free()
	
