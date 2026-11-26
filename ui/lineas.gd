extends Node2D

func _centro(nodo: Control) -> Vector2:
	var global_centro = nodo.get_global_transform() * (nodo.size / 2.0)
	return to_local(global_centro)

func _draw() -> void:
	for nodo in get_tree().get_nodes_in_group("nodos_mejora"):
		if not nodo.visible:
			continue
		for req in nodo.requisitos:
			var color := Color.WHITE if req.adquirido else Color(1, 1, 1, 0.3)
			draw_line(_centro(req), _centro(nodo), color, 3.0)
