class_name SquashButton extends Button

@export var target: CanvasItem              
@export var squash := Vector2(0.0, 0.18)
@export var down_time := 0.06
@export var release_time := 0.35

var deformation := Vector2.ZERO:
	set(v):
		deformation = v
		if _mat != null:
			_mat.set_shader_parameter(&"deformation", v)

var _mat: ShaderMaterial
var _tween: Tween

func _ready() -> void:
	if target == null:
		target = get_node_or_null("Sprite2D")
	if target == null:
		push_error("SquashButton '%s': sin 'target' (arrastra el Sprite2D)" % name)
		return
	var m := target.material as ShaderMaterial
	if m == null:
		push_error("SquashButton '%s': el target no tiene ShaderMaterial" % name)
		return
	_mat = m.duplicate()
	target.material = _mat
	_mat.set_shader_parameter(&"pivot_y", _base_y())
	button_down.connect(_press)
	button_up.connect(_release)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("grab"):
		play()

func _base_y() -> float:
	if target is Sprite2D:
		return (target as Sprite2D).get_rect().end.y   
	if target is Control:
		return (target as Control).size.y
	return 0.0

func _press() -> void:
	_kill()
	_tween = create_tween()
	_tween.tween_property(self, "deformation", squash, down_time)

func _release() -> void:
	_kill()
	_tween = create_tween()
	_tween.tween_property(self, "deformation", Vector2.ZERO, release_time) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func play() -> void:
	_kill()
	_tween = create_tween()
	_tween.tween_property(self, "deformation", squash, down_time)
	_tween.tween_property(self, "deformation", Vector2.ZERO, release_time) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _kill() -> void:
	if _tween != null and _tween.is_valid():
		_tween.kill()
