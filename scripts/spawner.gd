extends Node2D

signal food_n_changed(n: int)

@export var item_drop: PackedScene
@export var sway_degrees := 4.0
@export var sway_speed := 1.5
@export var offset := 12.0
@export var drop_interval := 0.08

@onready var hook: Marker2D = $Hook
@onready var food: Sprite2D = $Hook/Food

var food_n := 0
var time := 0.0

func _ready() -> void:
	position = Vector2(get_viewport_rect().size.x / 2.0, 50.0)

func _process(delta: float) -> void:
	time += delta
	rotation_degrees = sin(time * sway_speed) * sway_degrees

func on_button_pressed() -> void:
	if food_n == 0:
		_set_food_n(10)
	else:
		_drop()

func _drop() -> void:
	var n := food_n
	_set_food_n(0)
	for i in n:
		_spawn_food()
		if drop_interval > 0.0:
			await get_tree().create_timer(drop_interval).timeout

func _spawn_food() -> void:
	var food: Node2D = item_drop.instantiate()
	get_parent().add_child(food)
	food.global_position = hook.global_position + Vector2(randf_range(-offset, offset), 0.0)

func _set_food_n(n: int) -> void:
	food_n = n
	food.visible = n > 0
	food_n_changed.emit(n)
