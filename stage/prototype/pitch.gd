extends Node2D

var orange_score: int = 0
var magenta_score: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_goal_b_body_entered(_body: Node2D) -> void:
	orange_score+= 1
	show_score()
func _on_goal_a_body_entered(_body: Node2D) -> void:
	magenta_score+= 1
	show_score()

func show_score():
	print(orange_score,  " - " , magenta_score)
