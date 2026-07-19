class_name Ears extends Area2D

@onready var sprite: Sprite2D = $Sprite2D

signal grapple
signal grapple_done

var original_position: Vector2

var extending: bool = false
var grappling: bool = false
var charge_amount: float = 0
var max_charge: float = 200
var extend_time: float = .4
var retract_time: float = .1

var extending_tween: Tween

func _ready() -> void:
	original_position = position

func charge(delta: float) -> void:
	if extending:
		return
	
	charge_amount += delta * 200
		
	
	if charge_amount >= max_charge:
		charge_amount = max_charge
		sprite.frame = 3
		return
	
	if charge_amount >= max_charge * .75:
		sprite.frame = 2
	elif charge_amount >= max_charge * .5:
		sprite.frame = 1
	else:
		sprite.frame = 0

func _process(_delta) -> void:
	if !grappling:
		return

	if extending_tween:
		extending_tween.kill()
		extending_tween = null
	retract()
	grappling = false

func cancel_charge() -> void:
	sprite.frame = 0
	charge_amount = 0

func extend() -> int:
	if extending:
		return 0
	extending = true
	sprite.frame = 0
	
	var amount_to_spend = int(floor(charge_amount / 50)) + 1
 
	if extending_tween:
		extending_tween.kill()
		extending_tween = null
	extending_tween = create_tween()
	extending_tween.set_trans(Tween.TRANS_QUAD)
	extending_tween.set_ease(Tween.EASE_OUT)
	extending_tween.tween_property(self, "position", position + Vector2.from_angle(rotation - 1.6666) * charge_amount, extend_time)
	retract()
	
	return amount_to_spend
	
func retract() -> void:
	if !extending_tween:
		extending_tween = create_tween()
	extending_tween.tween_property(self, "position", original_position, retract_time)
	await extending_tween.finished
	charge_amount = 0
	extending = false
	grapple_done.emit()

func get_target_x() -> int:
	var base = global_position.x
	if rotation > 0:
		return base + 32
	elif rotation < 0:
		return base - 32
	
	return base

func _on_body_entered(body: Node2D) -> void:
	if !extending:
		return
	grappling = true

	grapple.emit(body)
