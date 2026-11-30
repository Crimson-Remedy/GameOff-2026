extends Node

const WAIT_FOR_BUTTON := false # por si queremos dejar pausa (?)

#@onready var day_texture = $CalendarNumber
var calendar: CalendarNumberManager
enum Phase { IDLE, START, OPENING, DAY, UPGRADES, NIGHT }

signal phase_changed(new_phase: Phase)
signal day_started(d: int)
signal day_ended(d: int, quota_met: bool)
signal time_changed(time_left: float)

#const DAY_DURATION := 60.0

var phase: Phase = Phase.START
var day := 0
var time_left := 0.0
var minigame_active := false
var reja: RejaAnimation


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if phase != Phase.DAY:
		return
	time_left = maxf(time_left - delta, 0.0)
	time_changed.emit(time_left)
	if time_left <= 0.0:
		_end_day()

func start_new_game() -> void:
	day = 0
	prepare_day()

func reset() -> void:
	phase = Phase.START
	day = 0
	time_left = 0.0
	minigame_active = false
	



func register_delivery(food: Food) -> void:
	if not minigame_active:
		return
	Quota.add_delivery()
	Currency.add(Stats.get_stat(&"coin_per_item") * food.value_mult)

func _set_phase(p: Phase) -> void:
	phase = p
	minigame_active = (p == Phase.DAY or p == Phase.NIGHT)
	phase_changed.emit(p)

# --- Día --- 

func prepare_day() -> void:
	day += 1
	Quota.start(day)
	time_left = Stats.get_stat(&"shift_duration") 
	time_changed.emit(time_left)
	_set_phase(Phase.IDLE)
	if is_instance_valid(calendar):
		calendar.show_day(day)


func begin_day() -> void:
	if phase != Phase.IDLE:
		return
	_set_phase(Phase.OPENING)
	reja.animation_up()
	await reja.animation_player.animation_finished
	_set_phase(Phase.DAY)
	day_started.emit(day)

func _next_day() -> void:
	prepare_day()
	if not WAIT_FOR_BUTTON:
		begin_day()


func _end_day() -> void:
	_set_phase(Phase.UPGRADES)
	reja.animation_down()
	await reja.animation_player.animation_finished
	day_ended.emit(day, Quota.is_met())
	go_to_upgrades()

# --- Upgrades ---

func go_to_upgrades() -> void: # ------> CONECTAR CON LARA
	SceneManager.change_scene("res://ui/skill_tree.tscn")

func upgrades_closed() -> void:
	if Quota.is_met():
		_next_day()
	else:
		_start_night()

# --- Noche / Turno extra ---

func _start_night() -> void:
	_set_phase(Phase.NIGHT)
	_on_night_started()

func _on_night_started() -> void:
	pass

func finish_night() -> void:
	_next_day()
