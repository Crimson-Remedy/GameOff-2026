class_name CraneLever extends Node

signal value_changed(value: int) # -1, 0, 1 // Abajo/Izq, Neutro, Arriba/Dcha

@export var action_negative: StringName
@export var action_positive: StringName

var value := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for action in [action_negative, action_positive]:
		if not InputMap.has_action(action):
			push_error("Esa acción no existe")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var new_value := int(Input.get_axis(action_negative, action_positive))
	if new_value != value:
		value = new_value
		value_changed.emit(new_value)
