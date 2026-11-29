extends Control

const START_X_DEFAULT := 500.0
const START_X_WITH_CONTAINER := 1300.0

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
	grab_button.pressed.connect(crane.toggle_grab)
	crane.held_changed.connect(_on_held_changed)
	spawn_timer.timeout.connect(_spawn_food)
	_apply_unlocks()
	_on_held_changed(0)
	Shift_lever_panel.bind(crane.h_lever, crane.v_lever)
	Shift._start_day()

# PRUEBA  
func _unhandled_input(event: InputEvent) -> void:
	if not OS.is_debug_build(): return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_F1: Currency.add(10)
			KEY_F2: Currency.add(100)

func _on_held_changed(n: int) -> void:
	food_n_label.text = "Carga: %d" % n
	grab_button.text = "Soltar" if n > 0 else "Agarrar"

func _spawn_food() -> void:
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
