class_name NodoMejora extends TextureButton

@export var id: StringName
@export var requisitos: Array[NodoMejora] = []
@export var oculto := true
@export var rec : UpgradeData

@export var comprado := false
@export var texture_buy : Texture2D

const COLOR_SIN_COMPRAR := Color(0.3, 0.3, 0.3, 1.0)
const COLOR_COMPRADO := Color.WHITE

var texture_base: Texture2D
var current_nivel := 0

var adquirido: bool:
	get: return current_nivel >= 1 or comprado

signal comprado_mejora(nodo: NodoMejora)

func _ready() -> void:
	id = rec.id
	add_to_group("nodos_mejora")
	texture_base = texture_normal
	_create_click_mask()
	pressed.connect(_on_pressed)
	restaurar_estado()
	actualizar_visibilidad()
	
	
func restaurar_estado() -> void:
	current_nivel = Upgrades.get_nivel(id)
	comprado = current_nivel >= rec.max_level

func _on_pressed() -> void:
	if comprado:
		return
	if not Currency.spend(rec.base_cost):
		return
	current_nivel += 1
	Stats.buy(rec)
	Upgrades.set_nivel(id, current_nivel)
	if current_nivel >= rec.max_level:
		comprado = true
	comprado_mejora.emit(self)
	actualizar_visibilidad()
	
func requisitos_cumplidos() -> bool:
	for requisito in requisitos:
		if not requisito.adquirido: 
			return false
	return true

func actualizar_visibilidad() -> void:
	visible = requisitos_cumplidos() or not oculto
	disabled = comprado
	self_modulate = COLOR_COMPRADO if adquirido else COLOR_SIN_COMPRAR
	if comprado and texture_buy:
		texture_normal = texture_buy
		texture_disabled = texture_buy
	else:
		texture_normal = texture_base
		texture_disabled = texture_base
		
func _create_click_mask() -> void:
	if texture_normal == null:
		return
	var imagen := texture_normal.get_image()
	var mascara := BitMap.new()
	mascara.create_from_image_alpha(imagen, 0.1)
	texture_click_mask = mascara
	
func _get_tooltip(_at_position: Vector2) -> String:
	if rec == null:
		return ""
	var texto := "%s\nNivel: %d/%d" % [rec.display_name, current_nivel, rec.max_level]
	if comprado:
		texto += "\n(Completada)"
	else:
		texto += "\nCoste: %d" % rec.base_cost
	return texto
