extends Area2D

signal money_earned(amount : float)

@export var quantifier_value : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	money_earned.emit(body.ball_value * quantifier_value)
	body.queue_free()
	
