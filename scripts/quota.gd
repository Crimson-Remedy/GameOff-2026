extends Node

signal changed(delivered: int, required: int)
signal met

const BASE_QUOTA := 20
const QUOTA_GROWTH := 5

var required := BASE_QUOTA
var delivered := 0
var _met_emitted := false

func start(day: int) -> void:
	required = BASE_QUOTA + QUOTA_GROWTH * (day - 1)  
	delivered = 0
	_met_emitted = false
	changed.emit(delivered, required)
	

func reset() -> void:
	required = BASE_QUOTA
	delivered = 0
	_met_emitted = false
	changed.emit(delivered, required)

func add_delivery(n := 1) -> void:
	delivered += n
	changed.emit(delivered, required)
	if is_met() and not _met_emitted:
		_met_emitted = true
		met.emit()
		

func is_met() -> bool:
	return delivered >= required
	

func remaining() -> int:
	return maxi(required - delivered, 0)
	
