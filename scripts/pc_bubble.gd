class_name PcBubble extends TextureRect

@export var duration := 10.0             
@export var fade_time := 0.2
@export var auto_fit := true              
@export var max_font_size := 22
@export var min_font_size := 10

@onready var label: RichTextLabel = $RichTextLabel

var _tween: Tween

func _ready() -> void:
	add_to_group(&"pc_bubble")
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = false
	Shift.phase_changed.connect(_on_phase_changed)

func _on_phase_changed(p: int) -> void:
	if p != Shift.Phase.IDLE:
		hide_bubble()

func show_bubble(text: String, anchor_global: Vector2) -> void:
	_kill()
	label.text = text
	reset_size()                                      
	var vp := get_viewport_rect().size
	global_position = Vector2(
		clampf(anchor_global.x - size.x * 0.5, 8.0, vp.x - size.x - 8.0),
		clampf(anchor_global.y - size.y, 8.0, vp.y - size.y - 8.0))
	pivot_offset = Vector2(size.x * 0.5, size.y)       
	scale = Vector2(0.6, 0.6)
	modulate.a = 0.0
	visible = true
	if auto_fit:
		_fit_text()
	_tween = create_tween()
	_tween.tween_property(self, "modulate:a", 1.0, fade_time)
	_tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.2) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_tween.tween_interval(duration)
	_tween.tween_property(self, "modulate:a", 0.0, fade_time)
	_tween.tween_callback(hide_bubble)

func _fit_text() -> void:
	var fs := max_font_size
	label.add_theme_font_size_override(&"font_size", fs)
	while fs > min_font_size and label.get_minimum_size().y > label.size.y:
		fs -= 1
		label.add_theme_font_size_override(&"font_size", fs)

func hide_bubble() -> void:
	_kill()
	visible = false

func _kill() -> void:
	if _tween != null and _tween.is_valid():
		_tween.kill()
