class_name DisplayClock extends HBoxContainer

@export var digit_textures: Array[Texture2D] = []

@onready var min_tens: TextureRect = $TextureRect3
@onready var min_units: TextureRect = $TextureRect4
@onready var sec_tens: TextureRect = $TextureRect6
@onready var sec_units: TextureRect = $TextureRect7

var _last_shown: int = -1

func _ready() -> void:
	Shift.time_changed.connect(_on_time_changed)
	_on_time_changed(Shift.time_left)


func _on_time_changed(time_left: float) -> void:
	var total := int(ceil(time_left))
	if total == _last_shown:
		return
	_last_shown = total

	var minutes := mini(total / 60, 99)
	var seconds := total % 60

	min_tens.texture = digit_textures[minutes / 10]
	min_units.texture = digit_textures[minutes % 10]
	sec_tens.texture = digit_textures[seconds / 10]
	sec_units.texture = digit_textures[seconds % 10]
