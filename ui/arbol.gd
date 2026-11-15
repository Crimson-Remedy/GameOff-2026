extends Node2D

@onready var nodos: Array[NodoMejora] = []

func _ready() -> void:
	await get_tree().process_frame
	_recoger_nodos(self)
	for nodo in nodos:
		nodo.comprado_mejora.connect(_on_nodo_comprado)
	

func _recoger_nodos(padre: Node) -> void:
	for hijo in padre.get_children():
		if hijo is NodoMejora:
			nodos.append(hijo)
		_recoger_nodos(hijo)

func _on_nodo_comprado(_nodo: NodoMejora) -> void: 
	for nodo in nodos:
		nodo.actualizar_visibilidad()
	%Lineas.queue_redraw()
