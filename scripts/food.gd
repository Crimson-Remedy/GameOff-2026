extends Node2D

@export var gravity := 1200.0
var velocity := Vector2.ZERO

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	position += velocity * delta
	if global_position.y > get_viewport_rect().size.y + 100:
		queue_free()
