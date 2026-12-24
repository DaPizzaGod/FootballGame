class_name JumpBuffer
extends Node

@export_custom(PROPERTY_HINT_INPUT_NAME, 'show_builtin') var input_name: StringName
@export_range(0,0.5) var buffer_time: float

var _buffer_timer: float = 0.0

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(input_name):
		_buffer_timer = buffer_time

func _physics_process(delta: float) -> void:
	if _buffer_timer > 0.0:
		_buffer_timer -= delta


func is_buffer() -> bool:
	return _buffer_timer > 0.0

func reset() -> void:
	_buffer_timer = 0.0
