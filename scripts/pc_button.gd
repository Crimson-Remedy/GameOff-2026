class_name PcButton extends BaseButton

@export_multiline var bubble_text := ""
@export var bubble_offset := Vector2.ZERO          

func _ready() -> void:
	pressed.connect(_on_pressed)
	Shift.phase_changed.connect(func(_p: int) -> void: _refresh())
	_refresh()

func _refresh() -> void:
	disabled = (Shift.phase != Shift.Phase.IDLE)

func _on_pressed() -> void:
	if Shift.phase != Shift.Phase.IDLE or bubble_text.is_empty():
		return
	var bubble := get_tree().get_first_node_in_group(&"pc_bubble") as PcBubble
	if bubble == null:
		push_warning("PcButton: no hay ningún PcBubble en la escena")
		return
	bubble.show_bubble(bubble_text, global_position + Vector2(size.x * 0.5, 0.0) + bubble_offset)
