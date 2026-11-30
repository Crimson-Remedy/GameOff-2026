class_name PcButton extends BaseButton

@export_multiline var bubble_text := ""
@export var bubble_pages: Array[String] = [] 
@export var bubble_offset := Vector2.ZERO          

@export_group("Parpadeo")
@export var pulse_until_pressed := false
@export var pulse_target: Control
@export var pulse_min_alpha := 0.25
@export var pulse_time := 0.6

@export_group("Al terminar el tutorial")
@export var suck_pivot := Vector2(1.0, 0.0)
@export var suck_time := 0.45

var _pulse_tween: Tween
var _pressed_once := false
var _dismissed := false

func _ready() -> void:
	pressed.connect(_on_pressed)
	Shift.phase_changed.connect(func(_p: int) -> void: _refresh())
	if pulse_until_pressed and Shift.tutorial_done:
		_dismiss(false)   # al volver de mejoras, la carta ya no está
		return
	_refresh()

func _refresh() -> void:
	disabled = (Shift.phase != Shift.Phase.IDLE)
	print("[", name, "] refresh | phase=", Shift.phase, " disabled=", disabled,
		" pulse=", pulse_until_pressed, " pressed_once=", _pressed_once)
	if disabled or _pressed_once:
		_stop_pulse()
	elif pulse_until_pressed:
		_start_pulse()


func _on_pressed() -> void:
	if Shift.phase != Shift.Phase.IDLE or _dismissed:
		return
	_pressed_once = true
	_stop_pulse()
	var bubble := get_tree().get_first_node_in_group(&"pc_bubble") as PcBubble
	if bubble == null:
		push_warning("PcButton: no hay ningún PcBubble en la escena")
		return
	var anchor := global_position + Vector2(size.x * 0.5, 0.0) + bubble_offset
	if not bubble_pages.is_empty():
		if not bubble.sequence_finished.is_connected(_on_tutorial_finished):
			bubble.sequence_finished.connect(_on_tutorial_finished, CONNECT_ONE_SHOT)
		bubble.show_pages(bubble_pages, anchor)
	elif not bubble_text.is_empty():
		bubble.show_bubble(bubble_text, anchor)


func _start_pulse() -> void:
	if _pulse_tween != null and _pulse_tween.is_valid():
		return
	var target := pulse_target if pulse_target != null else self
	print("[", name, "] START pulse sobre: ", target.name)
	_pulse_tween = create_tween().set_loops()
	_pulse_tween.tween_property(target, "modulate:a", pulse_min_alpha, pulse_time) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_pulse_tween.tween_property(target, "modulate:a", 1.0, pulse_time) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)


func _stop_pulse() -> void:
	if _pulse_tween != null and _pulse_tween.is_valid():
		_pulse_tween.kill()
	var target := pulse_target if pulse_target != null else self
	target.modulate.a = 1.0

func _on_tutorial_finished() -> void:
	print("[PcButton] tutorial finished")
	Shift.finish_tutorial()
	_dismiss(true)

func _dismiss(animated: bool) -> void:
	_dismissed = true
	_stop_pulse()
	disabled = true
	var target: Control = pulse_target if pulse_target != null else self
	if not animated:
		target.visible = false
		visible = false
		return
	target.pivot_offset = target.size * suck_pivot
	var t := create_tween()
	t.tween_property(target, "scale", Vector2.ONE * 1.15, 0.12)
	t.tween_property(target, "scale", Vector2.ZERO, suck_time) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	t.parallel().tween_property(target, "rotation", deg_to_rad(25.0), suck_time)
	t.tween_callback(func() -> void:
		target.visible = false
		visible = false)
		
		
