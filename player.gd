extends CharacterBody2D

var screen_size
var width
var height

func _ready() -> void:
	screen_size = get_viewport_rect().size
	width = $PlayerCollisionShape.shape.size.x
	height = $PlayerCollisionShape.shape.size.y

@export var speed = 800
@export var health = 100

func _process(_delta: float) -> void:
	pass

func get_input():
	var input_magnitude = Input.get_axis("move_left", "move_right")
	velocity = Vector2(input_magnitude, 0) * speed

func _physics_process(_delta: float):
	get_input()
	move_and_slide()
	position.x = clamp(
		position.x,
		width / 2,
		screen_size.x - width / 2
	)

func on_enemy_collided() -> void:
	health -= 10
	if (health == 0):
		# TODO: how do we pass data to a scene we switch to?
		# START HERE!!!
		get_tree().change_scene_to_file("res://game-over-screen.tscn")
