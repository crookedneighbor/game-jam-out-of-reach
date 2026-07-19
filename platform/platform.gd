@tool
class_name Platform extends StaticBody2D

@export var size: int = 1: set = _size_setter

@onready var left: Sprite2D = $Left
@onready var middle: Sprite2D = $Middle
@onready var right: Sprite2D = $Right
@onready var collision: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	update_sprites(size)
	if Engine.is_editor_hint():
		return

func _size_setter(val: int) -> void:
	size = val
	update_sprites(size)

func update_sprites(size: int) -> void:
	if !middle or !right or !left or !collision:
		return

	var width = 48 * size
	var offset = 24 * (size - 1)
	middle.region_rect = Rect2(0, 0, width, 16)
	right.position.x = 32 + offset
	left.position.x = -32 - offset
	
	collision.shape.size = Vector2(width + 32, 16)
