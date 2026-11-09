extends Control

@export var scene: PackedScene



func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_packed(scene)


func _on_options_button_pressed() -> void:
	#TODO: ¿cambio de escena o ventana emergente?
	pass # Replace with function body.


func _on_exit_button_pressed() -> void:
	pass # Replace with function body.
