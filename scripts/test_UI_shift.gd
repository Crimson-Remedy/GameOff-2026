extends Label

func _ready() -> void:
	Quota.changed.connect(func(_d: int, _r: int) -> void: _refresh())
	Shift.time_changed.connect(func(_t: float) -> void: _refresh())
	Shift.phase_changed.connect(func(_p: int) -> void: _refresh())
	_refresh()

func _refresh() -> void:
	var phase_name := "—"
	match Shift.phase:
		Shift.Phase.DAY: phase_name = "Día"
		Shift.Phase.NIGHT: phase_name = "Noche"
		Shift.Phase.UPGRADES: phase_name = "Mejoras"
	var t := int(ceil(Shift.time_left))
	text = "%s %d  ·  %02d:%02d  ·  Cuota %d/%d" % [
		phase_name, Shift.day, floori(t / 60.0), t % 60, Quota.delivered, Quota.required]
