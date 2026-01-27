extends RigidBody2D

@export var speed = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	linear_velocity.y = 100

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var collision = move_and_collide(linear_velocity)
	if (collision == null):
		linear_velocity.y = 0
