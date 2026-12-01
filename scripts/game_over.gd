class_name GameOver extends CanvasLayer

@export var fade_duration: float = 1.5
@export var message_text: String = "GAME OVER"
@export var main_menu_scene: String = "res://ui/main_menu.tscn"

@onready var fade_overlay: ColorRect = $FadeOverlay
@onready var message_label: Label = $MarginContainer/VBoxContainer/Label
@onready var menu_button: Button = $MarginContainer/VBoxContainer/MenuButton

var _is_ready: bool = false

func _enter_tree() -> void:
	Shift.game_over = self

func _ready() -> void:
	fade_overlay.modulate.a = 0.0
	message_label.text = message_text
	message_label.modulate.a = 0.0
	menu_button.modulate.a = 0.0
	menu_button.disabled = true

	menu_button.pressed.connect(_on_menu_button_pressed)
	Shift.game_over = self
	_is_ready = true

func _exit_tree() -> void:
	if Shift.game_over == self:
		Shift.game_over = null

func start_fade_out() -> void:
	if not _is_ready:
		await ready
	
	if fade_overlay == null or message_label == null or menu_button == null:
		push_error("Falta algún nodo hijo por cargar.")
		return
	var tween := create_tween()
	tween.set_parallel(false)

	tween.tween_property(fade_overlay, "modulate:a", 1.0, fade_duration)
	tween.tween_property(message_label, "modulate:a", 1.0, 0.6)
	tween.tween_property(menu_button, "modulate:a", 1.0, 0.4)

	tween.finished.connect(func() -> void:
		menu_button.disabled = false
	)

func _on_menu_button_pressed() -> void:
	menu_button.disabled = true
	SceneManager.change_scene(main_menu_scene)

var _active_tween: Tween

func reset_screen() -> void:
	if _active_tween and _active_tween.is_valid():
		_active_tween.kill()
	
	visible = false
	if fade_overlay:
		fade_overlay.modulate.a = 0.0
	if message_label:
		message_label.text = message_text
		message_label.modulate.a = 0.0
	if menu_button:
		menu_button.modulate.a = 0.0
		menu_button.disabled = true
