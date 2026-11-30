class_name PauseMenu extends Control

@export_category("Escenas")
@export var settings_menu: String
@export var main_menu: String

var count := 0

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	SceneManager.game_paused.connect(set_paused)

func set_paused():
	self.visible = true

func _unhandled_input(event):
	if event is InputEventKey and event.pressed:
		print("[Pause] tecla: ", event.as_text(), " | es pause: ", event.is_action_pressed("pause"))
	if not event.is_action_pressed("pause"):
		return
	if get_tree().paused:
		_on_resume_button_pressed()
	else:
		SceneManager.pause_game(true)
	get_viewport().set_input_as_handled()

func _on_resume_button_pressed() -> void:
	self.visible = false
	SceneManager.pause_game(false)

func _on_settings_button_pressed() -> void:
	SceneManager.pause_game(false)
	SceneManager.change_scene(settings_menu)

func _on_main_menu_button_pressed() -> void:
	SceneManager.pause_game(false)
	Shift.reset() 
	SceneManager.change_scene(main_menu)

func _on_exit_button_pressed() -> void:
	# TODO: mensaje para que no salga sin guardar. (TODO: Sistema de guardado)
	get_tree().quit()
