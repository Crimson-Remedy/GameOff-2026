extends Label


func _ready() -> void:
	Currency.changed.connect(_on_changed)
	_on_changed(Currency.money)

func _on_changed(c: float) -> void:
	text = "Money = %d" % int(c)
