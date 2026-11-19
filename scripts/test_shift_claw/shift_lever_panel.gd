class_name LeverPanel extends Node2D

@onready var h_view: LeverView = $HLeverView
@onready var v_view: LeverView = $VLeverView

func bind(h: CraneLever, v: CraneLever) -> void:
	h_view.bind(h)
	v_view.bind(v)
