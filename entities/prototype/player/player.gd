extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const JUMP_BUFFER_WINDOW = 0.15

var jump_buffer_timer:float = 0.0
var kick_strength: float = 130.0



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("w"):
		jump_buffer_timer = JUMP_BUFFER_WINDOW

	jump_buffer_timer -= delta 

	if jump_buffer_timer > 0 and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_buffer_timer = 0 

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("a", "d")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	for i in get_slide_collision_count():
		var c = get_slide_collision(i) 
		if c.get_collider().is_in_group("Ball"):
			c.get_collider().apply_central_impulse(-c.get_normal() * kick_strength)
			print("push")
