class_name RpgStatBar
extends HBoxContainer
## Barra de status reutilizável (HP, MP, XP) com rótulo e valor numérico.

@export var stat_label: String = "HP":
	set(value):
		stat_label = value
		_refresh()

@export var bar_color: Color = Color("#9e2a33"):
	set(value):
		bar_color = value
		_refresh_style()

@export var current_value: float = 100.0:
	set(value):
		current_value = value
		_refresh()

@export var max_value: float = 100.0:
	set(value):
		max_value = maxf(1.0, value)
		_refresh()

@onready var _name_label: Label = $NameLabel
@onready var _progress_bar: ProgressBar = $ProgressBar
@onready var _value_label: Label = $ProgressBar/ValueLabel


func _ready() -> void:
	_refresh_style()
	_refresh()


func set_values(current: float, maximum: float) -> void:
	max_value = maxf(1.0, maximum)
	current_value = clampf(current, 0.0, max_value)
	_refresh()


func _refresh_style() -> void:
	if not is_node_ready():
		return
	_progress_bar.add_theme_stylebox_override("background", DarkFantasyTheme.make_bar_bg())
	_progress_bar.add_theme_stylebox_override("fill", DarkFantasyTheme.make_bar_fill(bar_color))


func _refresh() -> void:
	if not is_node_ready():
		return
	_name_label.text = stat_label
	_progress_bar.max_value = max_value
	_progress_bar.value = clampf(current_value, 0.0, max_value)
	_value_label.text = "%d / %d" % [int(round(current_value)), int(round(max_value))]
