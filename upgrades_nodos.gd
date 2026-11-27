class_name UpgradesNodos extends Node

#var niveles: Dictionary = {}
#
#func get_nivel(id:StringName) -> int:
	#return niveles.get(id, 0)
	#
#func set_nivel(id:StringName, nivel: int) -> void:
	#niveles[id] = nivel
	#
#func reset() -> void:
	#niveles.clear()
	
func get_nivel(id:StringName) -> int:
	return Stats.levels.get(id, 0)
	
func set_nivel(id:StringName, nivel: int) -> void:
	Stats.set_level(id, nivel)
	
func reset() -> void:
	Stats.reset_levels()
