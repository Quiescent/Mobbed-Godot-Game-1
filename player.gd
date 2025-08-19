extends CharacterBody2D

func _ready() -> void:
	pass # Replace with function body.

@export var speed = 400

func _process(_delta: float) -> void:
	pass

func get_input():
	var input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_direction * speed

func _physics_process(_delta: float):
	get_input()
	move_and_slide()
