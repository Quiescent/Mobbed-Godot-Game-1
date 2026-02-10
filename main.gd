extends Node2D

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
