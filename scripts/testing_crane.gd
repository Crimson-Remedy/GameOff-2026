extends Control

@onready var crane: Node2D = $Crane
@onready var button: Button = $UI/CraneButton
@onready var food_l: Label = $UI/FoodLabel

func _ready() -> void:
	button.pressed.connect(crane.on_button_pressed)
	crane.food_n_changed.connect(_on_food_changed)
	_on_food_changed(0)

func _on_food_changed(n: int) -> void:
	food_l.text = "Food: %d" % n
	button.text = "Drop" if n > 0 else "Load"
