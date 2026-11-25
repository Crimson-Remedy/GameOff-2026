extends Node

signal stats_changed

const CATALOG := preload("res://data/upgrade_catalog.tres")
const BASE := { 
	&"coin_per_item": 5.0,
	&"hole_scale": 1, 
	&"pipe_rate": 0.1, 
	&"food_container": 0.0,
	&"spawn_rate": 0.2 }

var levels: Dictionary = {}
var _final: Dictionary = BASE.duplicate()

func _ready() -> void:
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
