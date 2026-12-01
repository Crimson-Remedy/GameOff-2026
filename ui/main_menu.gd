extends Control


@export var game_scene: String
@export var settings_menu: String

func _on_start_button_pressed() -> void:
	$StartButton.disabled = true
	Shift.new_game()
	SceneManager.change_scene_with_doors(game_scene)

func _on_options_button_pressed() -> void:
	SceneManager.change_scene(settings_menu)

func _on_exit_button_pressed() -> void:
	get_tree().quit()
