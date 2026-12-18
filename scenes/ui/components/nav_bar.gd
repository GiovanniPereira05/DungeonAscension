class_name NavBar
extends PanelContainer
## Barra de navegação principal entre Dungeon, Gathering, Inventory, Crafting e Map.

signal screen_selected(screen: ScreenIds.Screen)

var _buttons: Dictionary = {}
var _button_group: ButtonGroup = ButtonGroup.new()

@onready var _tab_container: HBoxContainer = $TabContainer


func _ready() -> void:
	theme_type_variation = &"IronPanel"
	_build_tabs()


func _build_tabs() -> void:
	for child in _tab_container.get_children():
		child.queue_free()
	_buttons.clear()

	for screen in ScreenIds.SCREEN_ORDER:
		var btn := Button.new()
		btn.text = ScreenIds.get_screen_title(screen)
		btn.icon = load(ScreenIds.get_screen_icon_path(screen))
		btn.expand_icon = false
		btn.toggle_mode = true
		btn.button_group = _button_group
		btn.theme_type_variation = &"NavTabButton"
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.custom_minimum_size = Vector2(0, 40)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.pressed.connect(_on_tab_pressed.bind(screen))
		_tab_container.add_child(btn)
		_buttons[screen] = btn

	set_active_screen(ScreenIds.Screen.DUNGEON)


func set_active_screen(screen: ScreenIds.Screen) -> void:
	if _buttons.has(screen):
		var btn: Button = _buttons[screen]
		btn.set_pressed_no_signal(true)


func _on_tab_pressed(screen: ScreenIds.Screen) -> void:
	screen_selected.emit(screen)
