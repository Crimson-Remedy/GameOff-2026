class_name Food extends Area2D

const TIER_MULT := [1.0, 2.0, 3.0]

@export var grav_ty := 1200.0
@export var floor_y := 500.0
@export var tier_textures: Array[Texture2D] = []

var velocity := Vector2.ZERO
var falling := false
var is_held := false

var tier := 1:
	set(v):
		tier = v
		if is_node_ready():
			_apply_tier()

var value_mult: float:
	get: return TIER_MULT[clampi(tier, 1, TIER_MULT.size()) - 1]

@onready var sprite: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group(&"food")
	_apply_tier()


func _apply_tier() -> void:
	var i := clampi(tier, 1, TIER_MULT.size()) - 1
	if i < tier_textures.size() and tier_textures[i] != null:
		sprite.texture = tier_textures[i]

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
	var spread := Stats.get_stat(&"drop_spread")
	velocity = Vector2(randf_range(-spread, spread), 0.0)
	falling = true
