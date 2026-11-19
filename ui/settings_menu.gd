extends Control

@onready var check_box: CheckBox = $VBoxContainer/HBoxContainer3/CheckBox
@onready var option_button: OptionButton = $VBoxContainer/HBoxContainer4/OptionButton
@onready var general_slider: HSlider = $VBoxContainer/HBoxContainer/GeneralSlider
@onready var music_slider: HSlider = $VBoxContainer/HBoxContainer2/MusicSlider
@onready var effects_slider: HSlider = $VBoxContainer/HBoxContainer5/EffectsSlider

func _ready() -> void:
	check_box.button_pressed = SceneManager.full_screen_check

func _on_check_box_pressed() -> void:
	if check_box.button_pressed:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_check_box_toggled(toggled_on: bool) -> void:
	SceneManager.full_screen_check = toggled_on

func _on_general_slider_value_changed(value: float) -> void:
	#TODO: Cuando esté el bus de Audio
	pass # Replace with function body.

func _on_music_slider_value_changed(value: float) -> void:
	#TODO: Cuando esté el bus de Audio
	pass # Replace with function body.

func _on_effects_slider_value_changed(value: float) -> void:
	#TODO: Cuando esté el bus de Audio
	pass # Replace with function body.

func _on_back_button_pressed() -> void:
	SceneManager.back_scene()
