extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var rand_angle = randf() * 90
	var rand_vel = Vector2((randf() * 100), randf() * 100)
	
	constant_linear_velocity = rand_vel
	constant_angular_velocity = rand_angle
