extends Area2D

signal money_earned(amount : float)

@export var quantifier_value : float = 2.0
@onready var label : Label = $Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = ("x" + str(quantifier_value))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	#print(body.ball_value * quantifier_value)
	#money += body.ball_value * quantifier_value
	money_earned.emit(body.ball_value * quantifier_value)
	body.queue_free()
	
