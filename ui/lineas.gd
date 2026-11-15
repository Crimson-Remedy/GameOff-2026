extends Node2D


func _draw() -> void:
	for nodo in get_tree().get_nodes_in_group("nodos_mejora"):
		if not nodo.visible:
			continue
		for req in nodo.requisitos:
			var desde = req.position + req.size / 2
			var hasta = nodo.position + nodo.size / 2
			var color := Color.WHITE if req.comprado else Color(1, 1, 1, 0.3)
			draw_line(desde, hasta, color, 3.0)
