extends Node

@export var lever: CraneLever
@export var axis := Vector2.RIGHT
@export var travel := 14.0

@onready var knob: Sprite2D = $Knob

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lever.value_changed.connect(_on_value_changed)


func _on_value_changed(v: int) -> void:
	create_tween().tween_property(knob, "position", axis * v * travel, 0.08)
