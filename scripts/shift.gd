extends Node

signal tutorial_finished

const WAIT_FOR_BUTTON := false

#@onready var day_texture = $CalendarNumber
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
var tutorial_done := false
var is_game_over: bool = false

var game_over: GameOver = null
var reja: RejaAnimation
var calendar: CalendarNumberManager

func new_game() -> void:
	get_tree().paused = false
	Shift.reset()
	Quota.reset()
	Currency.reset()
	Stats.reset_levels()
	Upgrades.reset()

func reset() -> void:
	phase = Phase.START
	day = 0
	time_left = 0.0
	minigame_active = false
	tutorial_done = false
	game_over = null
	reja = null
	calendar = null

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

#func reset() -> void:
	#phase = Phase.START
	#day = 0
	#time_left = 0.0
	#minigame_active = false
	#tutorial_done = false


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
	_set_phase(Phase.IDLE)
	time_changed.emit(time_left)
	if is_instance_valid(calendar):
		calendar.show_day(day)


func begin_day() -> void:
	tutorial_done = true
	if phase != Phase.IDLE:
		return
	# Tras volver de mejoras la escena nueva puede no estar lista todavía
	while not _reja_ready():
		await get_tree().process_frame
	_set_phase(Phase.OPENING)
	reja.animation_up()
	await reja.animation_player.animation_finished
	_set_phase(Phase.DAY)
	day_started.emit(day)

func _next_day() -> void:
	prepare_day()
	begin_day()


func _end_day() -> void:
	_set_phase(Phase.UPGRADES)
	if _reja_ready():
		reja.animation_down()
		await reja.animation_player.animation_finished
	day_ended.emit(day, Quota.is_met())
	go_to_upgrades()

# --- Upgrades ---

func go_to_upgrades() -> void: # ------> CONECTAR CON LARA
	SceneManager.change_scene("res://ui/skill_tree.tscn")

func upgrades_closed() -> void:
	if is_game_over:
		return
	if Quota.is_met():
		_next_day()
	else:
		is_game_over = true
		if is_instance_valid(game_over):
			game_over.start_fade_out()
		else:
			push_warning("Game_over no está disponible aún.")

# --- Noche / Turno extra ---

func _start_night() -> void:
	_set_phase(Phase.NIGHT)
	_on_night_started()

func _on_night_started() -> void:
	pass

func finish_night() -> void:
	_next_day()
	
# --- TUTORIAL ---
func finish_tutorial() -> void:
	if tutorial_done:
		return
	tutorial_done = true
	tutorial_finished.emit()
	await get_tree().create_timer(0.6).timeout
	begin_day()


func _reja_ready() -> bool:
	return is_instance_valid(reja) and reja.is_inside_tree()
