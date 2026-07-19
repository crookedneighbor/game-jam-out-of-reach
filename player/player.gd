extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -600.0

@onready var right_hand: Hand = $RightHand
@onready var left_hand: Hand = $LeftHand


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("jump") and is_on_floor():
	#	velocity.y = JUMP_VELOCITY
	if Input.is_action_pressed("right_hand"):
		right_hand.charge(delta)
	elif Input.is_action_just_released("right_hand"):
		right_hand.extend()
	if Input.is_action_pressed("left_hand"):
		left_hand.charge(delta)
	elif Input.is_action_just_released("left_hand"):
		left_hand.extend()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func grapple(body: Node2D) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", Vector2.UP * 100 + body.global_position, .3)

func _on_right_hand_grapple(body: Node2D) -> void:
	grapple(body)


func _on_left_hand_grapple(body: Node2D) -> void:
	grapple(body)
