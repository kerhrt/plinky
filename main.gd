extends Node2D

var ball_scene = preload("res://ball.tscn")
var money : float = 10.0
var balls_spawned : float = 1.0
var can_drop : bool = true
@export var money_label : Label
@export var cooldown_label : Label
@export var drop_ball_player : AudioStreamPlayer
@export var crazy_mode_player : AudioStreamPlayer
@export var drop_ball_timer : Timer
@export var crazy_mode_timer : Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for area in get_tree().get_nodes_in_group("drop_areas"):
		area.money_earned.connect(_on_money_earned)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cooldown_label.text = "Cooldown: " + str(snapped(drop_ball_timer.time_left, 0.01)) + "s"
	money_label.text = ("Money: " + str(money) + "$")

func _on_spawn_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("mouse_click"):
		var ball_instance = ball_scene.instantiate()
		ball_instance.position = get_global_mouse_position()
		add_child(ball_instance)

func _on_money_earned(amount : float) -> void:
	money += amount
	#print(money)



func _on_drop_ball_button_pressed() -> void:
	if can_drop == true:
		for i in range(balls_spawned):
			drop_ball_timer.start()
			can_drop = false
			drop_ball_player.set_pitch_scale(randf_range(0.5, 2))
			drop_ball_player.play()
			var ball_instance = ball_scene.instantiate()
			#ball_instance.position = Vector2(374, 65)
			var rand_pos = Vector2((randf_range(350, 400)), 65)
			ball_instance.position = rand_pos
			add_child(ball_instance)
		


func _on_crazy_mode_button_pressed() -> void:
	if money >= 100:
		crazy_mode_player.set_pitch_scale(randf_range(0.5, 2))
		crazy_mode_player.play()
		balls_spawned *= 10
		print("CRAZY MODE!!!!")
		money -= 100
	else:
		pass


func _on_drop_ball_timer_timeout() -> void:
	can_drop = true


func _on_decrease_cooldown_button_pressed() -> void:
	if money >= 50:
		drop_ball_timer.wait_time *= 0.8
		money -= 50
