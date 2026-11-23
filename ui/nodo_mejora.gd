class_name NodoMejora extends TextureButton

@export var id: StringName
@export var requisitos: Array[NodoMejora] = []
@export var oculto := true
@export var rec : UpgradeData

@export var comprado := false
@export var texture_buy : Texture2D

var texture_base: Texture2D
var current_nivel := 0

signal comprado_mejora(nodo: NodoMejora)

func _ready() -> void:
	add_to_group("nodos_mejora")
	texture_base = texture_normal
	_create_click_mask()
	pressed.connect(_on_pressed)
	actualizar_visibilidad()
	
func _on_pressed() -> void:
	if comprado:
		return
	if not Currency.spend(rec.base_cost):
		return
	if current_nivel < rec.max_level:
		current_nivel += 1
	else:
		comprado = true
		print(Currency.money)
	comprado_mejora.emit(self)
	print(current_nivel)
	
func requisitos_cumplidos() -> bool:
	for requisito in requisitos:
		if not requisito.comprado: 
			return false
	return true

func actualizar_visibilidad() -> void:
	visible = requisitos_cumplidos() or not oculto
	disabled = comprado
	if comprado and texture_buy:
		texture_normal = texture_buy
		texture_disabled = texture_buy
	else:
		texture_normal = texture_base
		
func _create_click_mask() -> void:
	if texture_normal == null:
		return
	var imagen := texture_normal.get_image()
	var mascara := BitMap.new()
	mascara.create_from_image_alpha(imagen, 0.1)
	texture_click_mask = mascara
