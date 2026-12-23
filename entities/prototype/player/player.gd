extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const JUMP_BUFFER_WINDOW = 0.15

var jump_buffer_timer:float = 0.0
@export var kick_strength: float 
@export var ball_radius: float
@onready var marker:Sprite2D = $Sprite2D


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
			marker.global_position = c.get_collider().global_position
			hit_ball(c)
			

func hit_ball(ball):
	var hit_pos:Vector2 = ball.get_position()
	var ball_center:Vector2 = ball.get_collider().global_position
	var hit_offset:float = hit_pos.y - ball_center.y

	var vertical_factor:float = clamp(hit_offset / ball_radius, -1.0, 1.0)

	var shot_direction = Vector2(
		-ball.get_normal().x,
		-vertical_factor
	).normalized()

	ball.get_collider().apply_impulse(
		shot_direction * kick_strength,
		hit_pos - ball.get_collider().global_position
	)
