class_name PlayerJumpState
extends State

signal landed_idle
signal landed_moving

var player: Player

func enter() -> void:
	player = actor as Player
	player.velocity.y = player.jump_velocity
	player.jump_buffer_timer = 0.0



func physics_update(delta: float) -> void:
	if not player:
		return
	
	var direction := Input.get_axis("move_left", "move_right")
	if not is_zero_approx(direction):
		player.velocity.x = direction * player.speed
	else:
		player.velocity.x = move_toward(player.velocity.x, 0.0, player.speed * delta)
		

	player.velocity += player.get_gravity() * delta


	player.move_and_slide()
	
	if player.is_on_floor():
		if not is_zero_approx(direction):
			landed_moving.emit()
		else:
			landed_idle.emit()
