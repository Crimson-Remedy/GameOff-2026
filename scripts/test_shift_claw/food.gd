class_name Food extends Area2D

@export var grav_ty := 1200.0
@export var floor_y := 500.0

var velocity := Vector2.ZERO
var falling := false
var is_held := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group(&"food")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not falling:
		return
	velocity.y += grav_ty * delta
	position += velocity * delta
	if global_position.y >= floor_y:
		global_position.y = floor_y
		velocity = Vector2.ZERO
		falling = false   # Reagarrable

func pick_up(new_parent: Node2D) -> void:
	is_held = true
	falling = false
	velocity = Vector2.ZERO
	reparent(new_parent, true)
	position = Vector2(randf_range(-12.0, 12.0), randf_range(-8.0, 8.0))
	

func drop(world: Node) -> void:
	reparent(world, true)
	is_held = false
	global_rotation = 0.0
	velocity = Vector2(randf_range(-40.0, 40.0), 0.0)
	falling = true
