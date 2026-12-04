extends Node2D

const SHEEP_SCENE = preload("res://prefabs/sheep.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in 10:
		var sheep : CharacterBody2D = SHEEP_SCENE.instantiate()
		add_child(sheep)
		var overlaps  = true
		while(overlaps):
			sheep.position.x = randi_range(500, 900)
			sheep.position.y = randi_range(300, 700)
			sheep.rotation = randf_range(-PI, PI)
			overlaps = sheep.test_move(sheep.global_transform, Vector2.ZERO)
		
