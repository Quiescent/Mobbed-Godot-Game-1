extends Node2D

@export var game_scene: PackedScene
@export var game_over_scene: PackedScene
@export var start_game_scene: PackedScene

var current_scene

func handle_start_game() -> void:
	if (current_scene != null):
		remove_child(current_scene)
		# current_scene.queue_free()
	current_scene = game_scene.instantiate()
	add_child(current_scene)
	current_scene.game_over.connect(handle_game_over)

func handle_game_over(score) -> void:
	remove_child(current_scene)
	# current_scene.queue_free()
	current_scene = game_over_scene.instantiate()
	add_child(current_scene)
	current_scene.set_score(score)
	current_scene.start_game.connect(handle_start_game)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_scene = start_game_scene.instantiate()
	add_child(current_scene)
	current_scene.start_game.connect(handle_start_game)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
