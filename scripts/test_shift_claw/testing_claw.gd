extends Control

const START_X_DEFAULT := 500.0
const START_X_WITH_CONTAINER := 1300.0

var _held_n := 0

@export var mano_container: CanvasItem
@export var food_container: CanvasItem
@export var food_pipe: CanvasItem

@export var food_scene: PackedScene
@export var max_food := 12
@export var food_spawn_start_x: int
@export var food_spawn_ending_x := 1060

@onready var crane: Crane = $Crane
@onready var grab_button: Button = $UI/GrabButton
@onready var food_n_label: Label = $UI/FoodLabel
@onready var spawn_timer: Timer = $Timer
#Testing error
@onready var Shift_lever_panel: LeverPanel = $"UI/Shift lever"

func _ready() -> void:
	Stats.stats_changed.connect(_on_stats_changed)
	Shift.phase_changed.connect(func(_p: int) -> void: _update_spawn_timer())
	grab_button.pressed.connect(crane.toggle_grab)
	#grab_button.pressed.connect(_on_grab_pressed)
	crane.held_changed.connect(_on_held_changed)
	Shift.phase_changed.connect(func(_p: int) -> void: _refresh_grab_button())
	spawn_timer.timeout.connect(_spawn_food)
	_apply_unlocks()
	_on_held_changed(0)
	Shift_lever_panel.bind(crane.h_lever, crane.v_lever)
	_refresh_grab_button()
	match Shift.phase:
		Shift.Phase.START: Shift.start_new_game()
		Shift.Phase.UPGRADES: Shift.upgrades_closed()


func _update_spawn_timer() -> void:
	var rate := Stats.get_stat(&"spawn_rate")
	if not Shift.minigame_active or rate <= 0.0:
		spawn_timer.stop()
		return
	var interval := 1.0 / rate
	if spawn_timer.is_stopped() or absf(spawn_timer.wait_time - interval) > 0.001:
		spawn_timer.start(interval)

## PRUEBA  
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"grab"):
		grab_button.play()
		crane.toggle_grab()
						

func _on_grab_pressed() -> void:
	print("[Grab] pulsado | phase=", Shift.phase)
	match Shift.phase:
		Shift.Phase.IDLE:
			Shift.begin_day()
		Shift.Phase.DAY, Shift.Phase.NIGHT:
			crane.toggle_grab()


func _on_held_changed(n: int) -> void:
	_held_n = n
	food_n_label.text = "Carga: %d" % n
	_refresh_grab_button()

func _refresh_grab_button() -> void:
	if Shift.phase == Shift.Phase.IDLE:
		grab_button.text = "Empezar"
	else:
		grab_button.text = "Soltar" if _held_n > 0 else "Agarrar"
	grab_button.disabled = not (Shift.phase == Shift.Phase.IDLE or Shift.minigame_active)


func _spawn_food() -> void:
	if not Shift.minigame_active:               
		return
	if food_scene == null:
		return
	if get_tree().get_nodes_in_group(&"food").size() >= max_food:
		return
	var f: Food = food_scene.instantiate()
	f.tier = Stats.roll_food_tier()
	add_child(f)
	f.global_position = Vector2(randf_range(food_spawn_start_x, food_spawn_ending_x), -20.0)
	f.falling = true


func _apply_unlocks() -> void:
	var has_container := Stats.get_stat(&"food_container") > 0.0
	var has_pipe := Stats.get_stat(&"pipe_obtained") > 0.0
	food_spawn_start_x = START_X_WITH_CONTAINER if has_container else START_X_DEFAULT
	mano_container.visible = has_container
	food_container.visible = has_container
	food_pipe.visible = has_pipe
	
	


func _on_stats_changed() -> void:
	_apply_unlocks()
