class_name UpgradeData extends Resource

@export var id: StringName
@export var display_name: String
# Añadir un display_text-> Descripción de la mejora. 
@export var base_cost: float = 10.0
@export var cost_growth: float = 1.15
@export var max_level: int = 1
@export var effects: Array[UpgradeEffect] = []
