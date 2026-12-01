class_name Crane extends Node2D

signal held_changed(n: int)
# Añadimos los nuevos valores para la garra
var speed_x := 250.0
var speed_y := 200.0


@export var chain_volume_db := -8.0
@export var chain_fade_speed := 300.0

@onready var chain_sfx: AudioStreamPlayer2D = $ChainSfx

@export var min_x := 80.0   # Cap de movimiento horizontal (WIP)
@export var max_x := 1072.0

@export var min_cable := 60.0   # Cap de movimiento vertical (WIP)
@export var max_cable := 440.0

#@export var capacity:= 10

@onready var h_lever: CraneLever = $HLever
@onready var v_lever: CraneLever = $VLever
@onready var claw: Node2D = $Claw
@onready var grab_area: Area2D = $Claw/GrabArea
@onready var hold: Marker2D = $Claw/Hold
@onready var cable: Line2D = $Cable   # Esto desaparecerá o será sustituido por sprite cuando lo cambie por Anyi

#Testing hook change
@onready var claw_sprite: Sprite2D = $Claw/Sprite2D
var claw_open: Texture2D = preload("res://assets/ganchos/gancho abierto.png")
var claw_closed: Texture2D = preload("res://assets/ganchos/gancho cerrado.png")
#
#@export var item_drop: PackedScene
var sway_degrees := 4.0
var sway_speed := 1.5
#@export var offset := 12.0
#@export var drop_interval := 0.08

#@onready var hook: Marker2D = $Hook
#@onready var food: Sprite2D = $Hook/Food

#var food_n := 0
var time := 0.0
var _held: Array[Food] = []
var is_held: bool = false

func _ready() -> void:
	position = Vector2(get_viewport_rect().size.x / 2.0, 50.0)
	chain_sfx.volume_db = -60.0
	chain_sfx.play()


func _process(delta: float) -> void:
	time += delta
	var moved := false
	if Shift.minigame_active:
		var before := Vector2(position.x, claw.position.y)
		var speed_x := Stats.get_stat(&"crane_speed_x")
		var speed_y := Stats.get_stat(&"crane_speed_y")
		position.x = clampf(position.x + h_lever.value * speed_x * delta, min_x, max_x)
		claw.position.y = clampf(claw.position.y + v_lever.value * speed_y * delta, min_cable, max_cable)
		moved = not before.is_equal_approx(Vector2(position.x, claw.position.y))
	rotation_degrees = sin(time * sway_speed) * maxf(Stats.get_stat(&"crane_sway"), 0.0)
	cable.points = PackedVector2Array([Vector2.ZERO, claw.position])
	_update_chain_sound(moved, delta)

func _update_chain_sound(moved: bool, delta: float) -> void:
	var target := chain_volume_db if moved else -60.0
	chain_sfx.volume_db = move_toward(chain_sfx.volume_db, target, chain_fade_speed * delta)

#func _unhandled_input(event: InputEvent) -> void:
	#if event.is_action_pressed(&"grab"):
		#toggle_grab()

func toggle_grab() -> void:
	if not Shift.minigame_active:
		return
	if _held.is_empty():
		_grab()
		claw_sprite.texture = claw_closed
		claw_sprite.offset.x = 605   # Las imágenes no comparten eje así que la he ajustado sorry por el número mágico 
	else:
		_release()
		claw_sprite.texture = claw_open
		claw_sprite.offset.x = 0

func _grab() -> void:
	var cap := roundi(Stats.get_stat(&"crane_capacity"))
	for area in grab_area.get_overlapping_areas():
		if _held.size() >= cap:
			break
		var food := area as Food
		if food == null:
			continue
		food.pick_up(hold)
		_held.append(food)
		is_held = true
	if not _held.is_empty():
		held_changed.emit(_held.size())
		

func _release() -> void:
	if is_held:
		for food in _held:
			food.drop(get_parent())
		_held.clear()
		is_held = false
		held_changed.emit(0)

#func on_button_pressed() -> void:
	#if food_n == 0:
		#_set_food_n(10)
	#else:
		#_drop()
#
#func _drop() -> void:
	#var n := food_n
	#_set_food_n(0)
	#for i in n:
		#_spawn_food()
		#if drop_interval > 0.0:
			#await get_tree().create_timer(drop_interval).timeout
#
#func _spawn_food() -> void:
	#var food: Node2D = item_drop.instantiate()
	#get_parent().add_child(food)
	#food.global_position = hook.global_position + Vector2(randf_range(-offset, offset), 0.0)
#
#func _set_food_n(n: int) -> void:
	#food_n = n
	#food.visible = n > 0
	#food_n_changed.emit(n)
