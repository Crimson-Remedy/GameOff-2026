extends Camera2D

@export var zoom_min := 0.4
@export var zoom_max := 1.5
@export var zoom_paso := 0.1


var drag := false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		drag = true


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			drag = false
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_cambiar_zoom(zoom_paso)
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_cambiar_zoom(-zoom_paso)
	elif event is InputEventMouseMotion and drag:
		position -= event.relative / zoom


func _cambiar_zoom(delta: float) -> void:
	var z := clampf(zoom.x + delta, zoom_min, zoom_max)
	zoom = Vector2(z, z)
