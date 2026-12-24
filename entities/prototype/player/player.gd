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

var ball_manager: BallManager = BallManager.new()

var jump_buffer_timer:float = 0.0

func _ready() -> void:
	_idle()
	fsm.state_changed.connect(_on_state_changed)

	ball_manager.player = self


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


	ball_manager.physics_update()



func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("w"):
		jump_buffer_timer = jump_buffer_window
		
