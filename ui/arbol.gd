extends Node2D

@onready var nodos: Array[NodoMejora] = []
@onready var label: Label = $CanvasLayer3/TextureRect/HBoxContainer/Label
@onready var button: TextureButton = $CanvasLayer3/Button

func _ready() -> void:
	Currency.money = 1180 # Pruebas
	label.text = str(Currency.money)
	await get_tree().process_frame
	_recoger_nodos(self)
	for nodo in nodos:
		nodo.comprado_mejora.connect(_on_nodo_comprado)
		nodo.actualizar_visibilidad()
	%Lineas.queue_redraw()
	

func _recoger_nodos(padre: Node) -> void:
	for hijo in padre.get_children():
		if hijo is NodoMejora:
			nodos.append(hijo)
		_recoger_nodos(hijo)

func _on_nodo_comprado(_nodo: NodoMejora) -> void: 
	for nodo in nodos:
		nodo.actualizar_visibilidad()
	%Lineas.queue_redraw()
	label.text = str(Currency.money)


func _on_button_pressed() -> void:
	var tween = create_tween()
	tween.tween_property(button, "scale", Vector2(0.15, 0.15), 0.03)
	await tween.finished
	var tween2 = create_tween()
	tween2.tween_property(button, "scale", Vector2(0.2, 0.2), 0.03)
	await tween2.finished
	SceneManager.back_scene()
