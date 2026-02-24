extends Node2D

@export var enemy_scene: PackedScene

@onready var player = $Player

func _ready() -> void:
	var window_size = get_viewport().get_visible_rect().size
	var posX = window_size.x / 2 - player.width / 2
	var posY = window_size.y - player.height / 2 - 100
	player.position.x = posX
	player.position.y = posY

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$PlayerHealthDisplay.text = str(player.health)


func _on_enemy_spawn_timer_timeout() -> void:
	var newEnemy = enemy_scene.instantiate()
	newEnemy.position.x = 40
	newEnemy.position.y = 10
	add_child(newEnemy)
