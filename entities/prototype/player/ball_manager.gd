class_name BallManager
extends RefCounted 

var player: Player

func physics_update() -> void:
	for i in player.get_slide_collision_count():
		var c = player.get_slide_collision(i) 
		if c.get_collider().is_in_group("Ball"):
			hit_ball(c)
			

func hit_ball(ball):
	var hit_pos:Vector2 = ball.get_position()
	var ball_center:Vector2 = ball.get_collider().global_position
	var hit_offset:float = hit_pos.y - ball_center.y

	var vertical_factor:float = clamp(hit_offset / player.ball_radius, -1.0, 1.0)

	var shot_direction = Vector2(
		-ball.get_normal().x,
		-vertical_factor
	).normalized()

	ball.get_collider().apply_impulse(
		shot_direction * player.kick_strength,
		hit_pos - ball.get_collider().global_position
	)
