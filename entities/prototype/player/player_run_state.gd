class_name PlayerRunState
extends State

signal idle
signal jump
signal fall

var player: Player


func enter() -> void:
	player = actor as Player


func physics_update(_delta: float) -> void:
	if not player:
		return

	var direction := Input.get_axis("a", "d")

	if is_zero_approx(direction):
		idle.emit()
		return

	player.velocity.x = direction * player.speed

	player.move_and_slide()

	if not player.is_on_floor():
		fall.emit()

	if player.jump_buffer.is_buffer() and player.is_on_floor():
		jump.emit()
