class_name PlayerSFX extends AudioStreamPlayer2D

const JUMP = preload("uid://gltbw2mlrrx1")
const LAND = preload("uid://2fgi68tlfls7")

func jump() -> void:
	_play(JUMP)

func land() -> void:
	_play(LAND)

func _play(_stream: AudioStreamWAV) -> void:
	stream = _stream
	_randomize_pitch()
	play()

func _randomize_pitch() -> void:
	pitch_scale = randf_range(0.8, 1.2)
