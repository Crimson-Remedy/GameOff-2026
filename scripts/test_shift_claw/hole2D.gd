extends Area2D

@onready var crane: Crane = $"../Crane"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for area in get_overlapping_areas():
		var food := area as Food
		if food == null or crane.is_held == true:
			continue
		food.falling = false                
		Currency.add(Stats.get_stat(&"coin_per_item"))
		food.queue_free()
