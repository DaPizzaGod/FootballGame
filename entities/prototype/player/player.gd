class_name Player
extends CharacterBody2D

@export_group("Movement")
@export var speed: float 
@export var jump_velocity: float 

@export_group("Kick Settings")
@export var kick_strength: float 
@export var ball_radius: float

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var fsm: FiniteStateMachine = $FiniteStateMachine
@onready var jump_buffer: JumpBuffer = $JumpBuffer


var ball_manager: BallManager = BallManager.new()


func _ready() -> void:
	_idle()
	fsm.state_changed.connect(_on_state_changed)

	ball_manager.player = self

	sprite_2d.material.set_shader_parameter("progress", 0.0)
	var spawn_tween : Tween = create_tween()
	spawn_tween.tween_property(sprite_2d.material, "shader_parameter/progress", 1, 1).set_ease(Tween.EASE_IN_OUT)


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


func _physics_process(_delta: float) -> void:


	ball_manager.physics_update()
