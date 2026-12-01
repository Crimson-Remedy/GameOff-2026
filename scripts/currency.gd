extends Node

signal changed(amount: float)

var money: float = 0.0


func add(n: float) -> void:
	money += n
	changed.emit(money)

func spend(n: float) -> bool:
	if money < n: return false
	money -= n
	changed.emit(money)
	return true

func reset() -> void:
	money = 0
