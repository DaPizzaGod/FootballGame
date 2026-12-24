class_name PlayerIdleState
extends State

signal jump
signal move
signal fall

var player: Player

func enter() -> void:
	player = actor as Player
	#player.velocity.x = move_toward(player.velocity.x, 0, player.speed)

func physics_update(delta: float) -> void:
	if not player.is_on_floor():
		fall.emit()

	player.velocity.x = move_toward(player.velocity.x, 0.0, player.speed * 2 * delta)

	var direction := Input.get_axis("a", "d")
	if not is_zero_approx(direction):
		move.emit()


	player.move_and_slide()

	if player.jump_buffer.is_buffer() and player.is_on_floor():
		jump.emit()
