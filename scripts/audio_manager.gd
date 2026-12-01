extends Node2D

@export var portal_cooldown := 0.35       
@export var portal_pitch_range := 0.06    

@onready var ambient: AudioStreamPlayer2D = $Ambient
@onready var portal: AudioStreamPlayer2D = $Portal

var _last_portal_ms := -100000

func _ready() -> void:
	start_ambient()

func start_ambient() -> void:
	if not ambient.playing:
		ambient.play()

func play_portal() -> void:
	var now := Time.get_ticks_msec()
	if now - _last_portal_ms < int(portal_cooldown * 1000.0):
		return
	_last_portal_ms = now
	portal.pitch_scale = randf_range(1.0 - portal_pitch_range, 1.0 + portal_pitch_range)
	portal.play()
