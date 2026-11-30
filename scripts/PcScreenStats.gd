class_name PcScreenStats extends Control

@onready var q_label: Label = $QLabel
@onready var m_label: Label = $MLabel



func _ready() -> void:
	print("[PcScreenStats] ready | tutorial_done=", Shift.tutorial_done)
	if Shift.tutorial_done:
		visible = true
	else:
		visible = false
		Shift.tutorial_finished.connect(_reveal, CONNECT_ONE_SHOT)
	_refresh()


func _reveal() -> void:
	print("[PcScreenStats] REVEAL | pos=", global_position, " size=", size)
	modulate.a = 0.0
	scale = Vector2(0.6, 0.6)
	pivot_offset = size * 0.5
	visible = true
	var t := create_tween().set_parallel()
	t.tween_property(self, "modulate:a", 1.0, 0.25)
	t.tween_property(self, "scale", Vector2.ONE, 0.25) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _process(_delta: float) -> void:
	_refresh()


func _refresh() -> void:
	var q := _quota_text()
	if q_label.text != q:
		q_label.text = q
	var m := _money_text()
	if m_label.text != m:
		m_label.text = m


func _quota_text() -> String:
	return "QUOTA: " + str(Quota.delivered) + "/" + str(Quota.required)

func _money_text() -> String:
	return "$" + str(Currency.money)
