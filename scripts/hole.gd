extends Area3D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	Stats.stats_changed.connect(_apply_size)
	_apply_size()

func _on_body_entered(body: Node3D) -> void:
	if not body.is_in_group("throwable"): return
	Currency.add(Stats.get_stat(&"coin_per_item"))
	body.queue_free()

func _apply_size() -> void:
	scale = Vector3.ONE * Stats.get_stat(&"hole_scale")
