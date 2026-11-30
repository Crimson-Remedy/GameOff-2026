class_name PcBubble extends TextureRect

signal sequence_finished  

@export var duration := 10.0             
@export var fade_time := 0.2
@export var auto_fit := true              
@export var max_font_size := 22
@export var min_font_size := 10
@export var chars_per_second := 45.0

@onready var label: RichTextLabel = $RichTextLabel

var _tween: Tween
var _type_tween: Tween
var _pages: Array[String] = []
var _page_index := 0
var _in_sequence := false


func _ready() -> void:
	add_to_group(&"pc_bubble")
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.bbcode_enabled = true
	visible = false
	Shift.phase_changed.connect(_on_phase_changed)

func _on_phase_changed(p: int) -> void:
	if p != Shift.Phase.IDLE:
		hide_bubble()

func show_bubble(text: String, anchor_global: Vector2) -> void:
	_in_sequence = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_open(anchor_global)
	_set_text(text)
	label.visible_ratio = 1.0
	_tween.tween_interval(duration)
	_tween.tween_property(self, "modulate:a", 0.0, fade_time)
	_tween.tween_callback(hide_bubble)


func show_pages(pages: Array[String], anchor_global: Vector2) -> void:
	if pages.is_empty():
		return
	_pages = pages
	_page_index = 0
	_in_sequence = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	_open(anchor_global)
	_show_page()


func _gui_input(event: InputEvent) -> void:
	if not _in_sequence:
		return
	if event is InputEventMouseButton and event.pressed \
			and event.button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		_advance()

func close_shrink() -> void:
	_kill()
	_in_sequence = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tween = create_tween()
	_tween.tween_property(self, "scale", Vector2.ONE * 1.1, 0.1)   # pequeño "inflado" antes
	_tween.tween_property(self, "scale", Vector2.ZERO, 0.3) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	_tween.tween_callback(hide_bubble)

func _advance() -> void:
	# Si todavía está escribiendo, el primer clic completa la página
	if _type_tween != null and _type_tween.is_valid() and _type_tween.is_running():
		_type_tween.kill()
		label.visible_ratio = 1.0
		return
	_page_index += 1
	if _page_index >= _pages.size():
		close_shrink()
		sequence_finished.emit()
		return
	_show_page()


func _show_page() -> void:
	_set_text(_pages[_page_index])
	_type_text()


func _type_text() -> void:
	if _type_tween != null and _type_tween.is_valid():
		_type_tween.kill()
	label.visible_ratio = 0.0
	var total := maxi(label.get_total_character_count(), 1)
	_type_tween = create_tween()
	_type_tween.tween_property(label, "visible_ratio", 1.0, total / chars_per_second)


# --- Común ---

func _open(anchor_global: Vector2) -> void:
	_kill()
	reset_size()
	var vp := get_viewport_rect().size
	global_position = Vector2(
		clampf(anchor_global.x - size.x * 0.5, 8.0, vp.x - size.x - 8.0),
		clampf(anchor_global.y - size.y, 8.0, vp.y - size.y - 8.0))
	pivot_offset = Vector2(size.x * 0.5, size.y)
	scale = Vector2(0.6, 0.6)
	modulate.a = 0.0
	visible = true
	_tween = create_tween()
	_tween.tween_property(self, "modulate:a", 1.0, fade_time)
	_tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.2) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _set_text(text: String) -> void:
	label.text = text
	if auto_fit:
		_fit_text()


func _fit_text() -> void:
	var fs := max_font_size
	label.add_theme_font_size_override(&"font_size", fs)
	while fs > min_font_size and label.get_minimum_size().y > label.size.y:
		fs -= 1
		label.add_theme_font_size_override(&"font_size", fs)


func hide_bubble() -> void:
	_kill()
	_in_sequence = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = false


func _kill() -> void:
	for t in [_tween, _type_tween]:
		if t != null and t.is_valid():
			t.kill()
