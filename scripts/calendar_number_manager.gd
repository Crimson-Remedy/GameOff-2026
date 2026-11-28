class_name CalendarNumberManager extends TextureRect

@export var day_dic: Dictionary[int, Texture2D] = {}   

func _ready() -> void:
	print("calendario: ", name)
	Shift.calendar = self
	if Shift.day > 0:
		show_day(Shift.day)

func _exit_tree() -> void:
	if Shift.calendar == self:
		Shift.calendar = null

func show_day(d: int) -> void:
	print("show_day(", d, ") | claves=", day_dic.keys(), " | tiene=", day_dic.has(d))
	var tex: Texture2D = day_dic.get(d)
	if tex != null:
		texture = tex
	else:
		push_warning("CalendarNumberManager: sin textura para el día %d" % d)
	print("  textura ahora=", texture, " | visible=", is_visible_in_tree(), " | size=", size)
