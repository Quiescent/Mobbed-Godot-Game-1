extends Node2D

@export var game_scene: PackedScene
@export var game_over_scene: PackedScene

var current_scene

# This seems like it was successful, right? :)

# NEXT:
#  - Pass the score into the game over screen.
#  - Finish and add the start screen.
#  - Start being creative.  "Doing stuff in it."

func handle_start_game() -> void:
	if (current_scene != null):
		remove_child(current_scene)
		# current_scene.queue_free()
	current_scene = game_scene.instantiate()
	add_child(current_scene)
	current_scene.game_over.connect(handle_game_over)

func handle_game_over() -> void:
	remove_child(current_scene)
	# current_scene.queue_free()
	current_scene = game_over_scene.instantiate()
	add_child(current_scene)
	current_scene.start_game.connect(handle_start_game)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	handle_start_game()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
