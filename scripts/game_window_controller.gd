extends SubViewportContainer

@export var window_rect := Rect2(256.0, 96.0, 640.0, 360.0):
	set(v):
		window_rect = v
		if is_node_ready():
			_apply()

@export var supersample := 2
@export var base_width := 1152.0

@onready var vp: SubViewport = $SubViewport
@onready var cam: Camera2D = $SubViewport/Camera2D

func _ready() -> void:
	stretch = false
	vp.size = Vector2i(size * supersample)
	vp.size_2d_override = Vector2i(size)
	vp.size_2d_override_stretch = true
	scale = Vector2.ONE / supersample

func _apply() -> void:
	stretch = false
	vp.size = Vector2i(window_rect.size * supersample)
	vp.size_2d_override = Vector2i(window_rect.size)
	vp.size_2d_override_stretch = true
	cam.zoom = Vector2.ONE * (window_rect.size.x / base_width)
	set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	position = window_rect.position
	size = vp.size
	scale = Vector2.ONE / supersample
