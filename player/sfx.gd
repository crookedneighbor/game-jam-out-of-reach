extends AudioStreamPlayer2D

const JUMP = preload("uid://gltbw2mlrrx1")

func jump() -> void:
	stream = JUMP
	_randomize_pitch()
	play()

func _randomize_pitch() -> void:
	pitch_scale = randf_range(0.8, 1.2)
