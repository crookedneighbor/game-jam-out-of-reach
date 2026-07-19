class_name Hand extends Area2D

@export_enum("Left", "Right") var hand_direction: String

signal grapple

var original_position: Vector2
var charge_direction: Vector2
var extend_direction: Vector2

var extending: bool = false
var charge_amount: float = 0
var max_charge: float = 200
var extend_time: float = .4
var retract_time: float = .1

func _ready() -> void:
	original_position = position
	if hand_direction == "Left":
		charge_direction = Vector2.RIGHT + Vector2.DOWN
		extend_direction = Vector2.LEFT + Vector2.UP
	else:
		charge_direction = Vector2.LEFT + Vector2.DOWN
		extend_direction = Vector2.RIGHT + Vector2.UP

func charge(delta: float) -> void:
	if extending:
		return
	
	charge_amount += delta * 200
	
	if charge_amount >= max_charge:
		charge_amount = max_charge
		return

	var tween = create_tween()
	tween.tween_property(self, "position", position + charge_direction * charge_amount / 50, 0.1)

func extend() -> void:
	if extending:
		return
	extending = true

	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position", position + extend_direction * charge_amount, extend_time)
	tween.tween_property(self, "position", original_position, retract_time)
	await tween.finished
	
	charge_amount = 0
	extending = false
	


func _on_body_entered(body: Node2D) -> void:
	if !extending:
		return
	grapple.emit(body)
