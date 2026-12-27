extends CharacterBody2D

const SPEED = 280.0
const JUMP_VELOCITY = -640.0
const GRAVITY = 1400.0
const FALL_LIMIT = 900.0

@onready var start_position := position


func _physics_process(delta: float) -> void:
	velocity.y += GRAVITY * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	velocity.x = Input.get_axis("move_left", "move_right") * SPEED
	move_and_slide()

	# Fell off the level: go back to the start.
	if position.y > FALL_LIMIT:
		position = start_position
		velocity = Vector2.ZERO
