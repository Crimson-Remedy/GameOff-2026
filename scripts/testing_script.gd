extends Node

func _unhandled_input(event: InputEvent) -> void:
	if not OS.is_debug_build(): return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_F1: Currency.add(10)
			KEY_F2: Currency.add(100)
