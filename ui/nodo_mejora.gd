class_name NodoMejora extends Button

@export var id: StringName
@export var requisitos: Array[NodoMejora] = []
@export var oculto := true

@export var comprado := false

signal comprado_mejora(nodo: NodoMejora)

func _ready() -> void:
	add_to_group("nodos_mejora")
	pressed.connect(_on_pressed)
	actualizar_visibilidad()
	
func _on_pressed() -> void:
	if comprado:
		return
	comprado = true
	self.add_theme_color_override("", Color(0.6, 1.0, 0.6)) 
	comprado_mejora.emit(self)
	
func requisitos_cumplidos() -> bool:
	for requisito in requisitos:
		if not requisito.comprado: 
			return false
	return true

func actualizar_visibilidad() -> void:
	visible = requisitos_cumplidos() or not oculto
	disabled = comprado
