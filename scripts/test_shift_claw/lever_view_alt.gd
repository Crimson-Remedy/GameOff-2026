class_name LeverView_alt extends Node2D

@export var lever: CraneLever
#@export var axis := Vector2.RIGHT
#@export var travel := 14.0

@export var texture_negative: Texture2D
@export var texture_neutral: Texture2D
@export var texture_positive: Texture2D

@onready var stick: Sprite2D = $Stick
#@onready var knob: Sprite2D = $Knob

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_on_value_changed(0)
	if lever != null:
		bind(lever)
	#lever.value_changed.connect(_on_value_changed)

func bind(l: CraneLever) -> void:
	lever = l
	if not l.value_changed.connect(_on_value_changed):
		l.value_changed.connect(_on_value_changed)
	_on_value_changed(l.value)

func _on_value_changed(v: int) -> void:
	match v:
		-1: stick.texture = texture_negative
		1: stick.texture = texture_positive
		_: stick.texture = texture_neutral
	#create_tween().tween_property(knob, "position", axis * v * travel, 0.08)
