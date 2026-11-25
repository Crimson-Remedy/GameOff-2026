class_name RejaAnimation
extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	Shift.reja = self

func animation_up() -> void:
	animation_player.play("reja_up")
	await animation_player.animation_finished
	
func animation_down() -> void:
	animation_player.play("reja_down")
	await animation_player.animation_finished
