extends Area2D

@onready var crane: Crane = $"../Crane"
@onready var _base_scale := scale

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Stats.stats_changed.connect(_apply_size)
	_apply_size()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for area in get_overlapping_areas():
		var food := area as Food
		if food == null or crane.is_held == true:
			continue
		food.falling = false                
		Shift.register_delivery()
		food.queue_free()

# PRUEBA SIZE
func _apply_size() -> void:
	scale = _base_scale * Stats.get_stat(&"hole_scale")
