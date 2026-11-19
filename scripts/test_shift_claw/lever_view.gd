class_name LeverView extends Node2D

@onready var _poses: Dictionary = {
	-1: $Negative,
	0: $Neutral,
	1: $Positive,
}

func _ready() -> void:
	show_pose(0)

func bind(lever: CraneLever) -> void:
	lever.value_changed.connect(show_pose)
	show_pose(lever.value)

func show_pose(v: int) -> void:
	for key in _poses:
		_poses[key].visible = (key == v)
