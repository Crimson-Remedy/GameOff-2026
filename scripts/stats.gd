extends Node

signal stats_changed

const CATALOG := preload("res://data/upgrade_catalog.tres")
const BASE := { 
	&"coin_per_item": 5.0,
	&"hole_scale": 1.0, 
	&"pipe_rate": 0.1, 
	&"food_container": 0.0,
	&"spawn_rate": 0.5,
	&"crane_capacity": 1.0,
	&"crane_speed_x": 250.0,
	&"crane_speed_y": 200.0,
	&"crane_sway": 4.0,
	&"drop_spread": 40.0,
	&"tier_2_chance": 0.0,
	&"tier_3_chance": 0.0,
	&"shift_duration": 60.0,
	&"pipe_obtained": 0.0
	
	 }

var levels: Dictionary = {}
var _final: Dictionary = BASE.duplicate()

func _ready() -> void:
	_recalculate()

func reset_levels() -> void:
	levels.clear()
	_recalculate()

func get_stat(s: StringName) -> float:
	return _final[s]

func get_cost(u: UpgradeData) -> float:
	var lvl: int = levels.get(u.id, 0)
	return u.base_cost * pow(u.cost_growth, lvl)

func buy(u: UpgradeData) -> bool:
	var lvl: int = levels.get(u.id, 0)
	if lvl >= u.max_level: return false
	if not Currency.spend(get_cost(u)): return false
	levels[u.id] = lvl + 1
	_recalculate()
	return true

func roll_food_tier() -> int:
	var p3 := clampf(get_stat(&"tier_3_chance"), 0.0, 1.0)
	var p2 := clampf(get_stat(&"tier_2_chance"), 0.0, 1.0 - p3)
	var roll := randf()
	if roll < p3:
		return 3
	if roll < p3 + p2:
		return 2
	return 1


func set_level(id: StringName, level: int) -> void:
	var upgrade = _find_upgrade(id)
	if upgrade == null:
		push_error("No se encuentra" % id)
	levels[id] = clampi(level, 0, upgrade.max_level)
	_recalculate()

func _find_upgrade(id: StringName):
	for u in CATALOG.items:
		if u.id == id:
			return u
	return null

func _recalculate() -> void:
	_final = BASE.duplicate()
	for u in CATALOG.items:
		var lvl: int = levels.get(u.id, 0)
		if lvl == 0: continue
		for e in u.effects:
			match e.op:
				UpgradeEffect.Operation.MULT_TOTAL:
					_final[e.stat] *= 1.0 + e.value_per_level * lvl
				UpgradeEffect.Operation.ADD:
					_final[e.stat] += e.value_per_level * lvl
	stats_changed.emit()
