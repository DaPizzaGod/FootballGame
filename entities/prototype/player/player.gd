class_name Player
extends CharacterBody2D

@export_group("Movement")
@export var speed: float 
@export var jump_velocity: float 
@export_range(0, 1) var jump_buffer_window: float

@export_group("Kick Settings")
@export var kick_strength: float 
@export var ball_radius: float

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var fsm: FiniteStateMachine = $FiniteStateMachine

var jump_buffer_timer:float = 0.0

func _ready() -> void:
	_idle()
	fsm.state_changed.connect(_on_state_changed)


func _on_state_changed() -> void:
	pass


func _idle() -> void:
	var idle_state :State = fsm.change_state(PlayerIdleState) as PlayerIdleState
	idle_state.jump.connect(_jump, CONNECT_ONE_SHOT)
	idle_state.move.connect(_run, CONNECT_ONE_SHOT)
	idle_state.fall.connect(_fall, CONNECT_ONE_SHOT)


func _jump() -> void:
	var jump_state :State= fsm.change_state(PlayerJumpState) as PlayerJumpState
	jump_state.landed_moving.connect(_run, CONNECT_ONE_SHOT)
	jump_state.landed_idle.connect(_idle, CONNECT_ONE_SHOT)


func _run() -> void:
	var run_state :State= fsm.change_state(PlayerRunState) as PlayerRunState
	run_state.jump.connect(_jump, CONNECT_ONE_SHOT)
	run_state.idle.connect(_idle, CONNECT_ONE_SHOT)
	run_state.fall.connect(_fall, CONNECT_ONE_SHOT)


func _fall() -> void:
	_jump()
	velocity.y = 0.0	


func _physics_process(delta: float) -> void:
	jump_buffer_timer -= delta 



func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("w"):
		jump_buffer_timer = jump_buffer_window
		




'''
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("w"):
		jump_buffer_timer = jump_buffer_window

	jump_buffer_timer -= delta 

	if jump_buffer_timer > 0 and is_on_floor():
		velocity.y = jump_velocity
		jump_buffer_timer = 0 

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("a", "d")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()

	for i in get_slide_collision_count():
		var c = get_slide_collision(i) 
		if c.get_collider().is_in_group("Ball"):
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
'''
