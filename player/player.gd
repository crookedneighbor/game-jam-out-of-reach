extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -600.0

var falling: bool = false

@onready var ears: Ears = $Ears
@onready var left_ear_line = $LeftEarLine
@onready var left_ear_connector: Node2D = $LeftEarConnector
@onready var right_ear_line: Line2D = $RightEarLine
@onready var right_ear_connector: Node2D = $RightEarConnector
@onready var sfx: PlayerSFX = $SFX
@onready var reach_meter: CanvasLayer = $ReachMeter
@onready var animation: AnimationPlayer = $AnimationPlayer

func _process(_delta: float) -> void:
		
	right_ear_line.points = [
		right_ear_line.to_local(right_ear_connector.global_position - (Vector2.LEFT * 8)),
		right_ear_line.to_local(ears.global_position - (Vector2.LEFT * 8) + (Vector2.UP * 10))
	]
	left_ear_line.points = [
		left_ear_line.to_local(left_ear_connector.global_position - (Vector2.RIGHT * 8)),
		left_ear_line.to_local(ears.global_position - (Vector2.RIGHT * 8) + (Vector2.UP * 10))
	]

func _physics_process(delta: float) -> void:
	if is_on_floor():
		if falling:
			falling = false
			sfx.land()
	else:
		velocity += get_gravity() * delta
		falling = true

	if Input.is_action_just_pressed("ears"):
		animation.play("charge")
	if Input.is_action_pressed("ears"):
		ears.charge(delta)
	elif Input.is_action_just_released("ears"):
		if !reach_meter.can_extend():
			ears.cancel_charge()
		else:
			left_ear_line.visible = true
			right_ear_line.visible = true
			var amt = ears.extend()
			reach_meter.use(amt)
	elif Input.is_action_just_pressed("drop") and is_on_floor():
		global_position.y = global_position.y + 10
		# TODO - rename to account for adding/subtracing reach
		reach_meter.use(-5)
	
	# Debug
	#if Input.is_action_pressed("ui_up"):
	#	velocity += Vector2.UP * 50
	
	if Input.is_action_pressed("right") and ears.rotation < .45:
		ears.rotation += delta * 2
	if Input.is_action_pressed("left") and ears.rotation > -.45:
		ears.rotation -= delta * 2

	move_and_slide()

func grapple(body: Node2D) -> void:
	sfx.jump()
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	var y_pos = body.global_position.y
	var x_pos = ears.get_target_x()
	if body is Moon:
		y_pos -= 1200
		x_pos = body.global_position.x
	tween.tween_property(self, "global_position", Vector2.UP * 100 + Vector2(x_pos, y_pos), .3)
	

func _on_right_hand_grapple(body: Node2D) -> void:
	grapple(body)

func _on_ears_grapple_done() -> void:
	left_ear_line.visible = false
	right_ear_line.visible = false
	animation.play("idle")
