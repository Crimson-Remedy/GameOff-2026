class_name UpgradesNodos extends Node

var niveles: Dictionary = {}

func get_nivel(id:StringName) -> int:
	return niveles.get(id, 0)
	
func set_nivel(id:StringName, nivel: int) -> void:
	niveles[id] = nivel
	
func reset() -> void:
	niveles.clear()
