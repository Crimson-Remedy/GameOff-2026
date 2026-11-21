class_name PauseMenu extends Control

@export_category("Escenas")
@export var settings_menu: String
@export var main_menu: String

func _ready():
	visible = false
	SceneManager.game_paused.connect(set_paused)

func set_paused():
	self.visible = true

func _unhandled_input(event):
	if event.is_action_pressed("pause"):
		if get_tree().paused:
			_on_resume_button_pressed()
		else:
			SceneManager.pause_game(true)
		get_viewport().set_input_as_handled()

func _on_resume_button_pressed() -> void:
	self.visible = false
	SceneManager.pause_game(false)

func _on_settings_button_pressed() -> void:
	SceneManager.change_scene(settings_menu)

func _on_main_menu_button_pressed() -> void:
	SceneManager.change_scene(main_menu)

func _on_exit_button_pressed() -> void:
	# TODO: mensaje para que no salga sin guardar. (TODO: Sistema de guardado)
	get_tree().quit()
