extends CharacterBody2D
#Demo coment in script
# === CONSTANTS ===
const MAX_SPEED := 250.0           # Normal top speed
const ACCELERATION := 800.0        # How fast player reaches target speed
const JUMP_VELOCITY := -400.0      # Jump strength
const SLIDE_MULTIPLIER := 1.8      # Speed multiplier while sliding on ground
const FRICTION := 600.0            # How quickly player slows when no input

# === MAIN LOOP ===
func _physics_process(delta: float) -> void:
	# Apply gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement input
	var direction := Input.get_axis("left", "right")
	var sliding := Input.is_action_pressed("slide")

	if direction != 0:
		var target_speed := MAX_SPEED

		# Only apply slide boost if on ground
		if sliding and is_on_floor():
			target_speed *= SLIDE_MULTIPLIER

		# Accelerate smoothly toward target speed
		velocity.x = move_toward(velocity.x, direction * target_speed, ACCELERATION * delta)
	else:
		# Apply friction when no input
		if abs(velocity.x) > 0:
			velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

	move_and_slide()
