extends Node

signal game_paused

const DOOR_SCENE := preload("res://ui/door.tscn")

var door: Control
var anim_laterales: AnimationPlayer
var anim_verticales: AnimationPlayer
var color_rect: ColorRect
var color_rect2: ColorRect

var scenes : Array[String] = []
var full_screen_check : bool = false


func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)

	door = DOOR_SCENE.instantiate()
	layer.add_child(door)
	door.visible = false
	anim_laterales = door.get_node("AnimationPlayer")
	anim_verticales = door.get_node("AnimationPlayer2")
	color_rect = door.get_node("ColorRect")
	color_rect2 = door.get_node("ColorRect2")

func pause_game(pause: bool):
	get_tree().paused = pause
	if pause:
		game_paused.emit()

func change_scene(scene: String):
	get_tree().paused = false
	var current = get_tree().current_scene.scene_file_path
	if current != "":
		scenes.append(current)
	get_tree().change_scene_to_file(scene)
	
func change_scene_with_doors(scene: String) -> void:
	get_tree().paused = false
	var tween1 := create_tween()
	tween1.tween_property(color_rect2, "modulate:a", 0.0, 1)
	door.visible = true

	get_tree().change_scene_to_file(scene)
	await get_tree().process_frame
	await get_tree().process_frame

	anim_laterales.play("abrir_puertas1")
	await get_tree().create_timer(0.3).timeout
	anim_verticales.play("abrir_puertas2")
	var tween2 := create_tween()
	tween2.tween_property(color_rect, "modulate:a", 0.0, 5)
	await anim_verticales.animation_finished
	door.visible = false


func back_scene():
	get_tree().paused = false
	if scenes.size() > 0:
		var escena_anterior = scenes.pop_back()
		get_tree().change_scene_to_file(escena_anterior)
