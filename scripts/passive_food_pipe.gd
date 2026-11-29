class_name PassiveFoodPipe extends TextureRect

signal emitted

@export var food_scene: PackedScene
@export var throwingSpeed = 150.0
@export var spread := 30.0
@export var max_food := 40.0
@export var enabled := false

var acc := 0.0


@onready var mouth: Marker2D = $FoodCannon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _spawn() -> void:
	var f: Food = food_scene.instantiate()
	f.tier = Stats.roll_food_tier()
	mouth.add_child(f)
	f.global_position = mouth.global_position
	f.global_scale = Vector2(1, 1)
	var dir:= Vector2.DOWN.rotated(mouth.global_rotation)
	f.velocity = dir * throwingSpeed + dir.orthogonal() * randf_range(-spread, spread)
	f.falling = true
	emitted.emit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not enabled or not Shift.minigame_active:
		return
	acc += Stats.get_stat(&"pipe_rate") * delta
	while acc >= 1.0:
		if get_tree().get_nodes_in_group(&"food").size() >= max_food:
			acc = 1.0
			return
		acc -= 1.0
		_spawn()
		
