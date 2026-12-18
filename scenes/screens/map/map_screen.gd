class_name MapScreen
extends VBoxContainer
## Estrutura visual inicial da tela de Map (progressão vertical da masmorra).

signal dungeon_requested

@onready var _current_region_label: Label = $HeaderPanel/HeaderRow/CurrentLocationLabel
@onready var _floor1_button: Button = $TowerScroll/VerticalColumn/PrisonersPitCard/PitVBox/FloorsRow/Floor1Button


func _ready() -> void:
	_current_region_label.text = "Posição Atual: Fosso dos Carcereiros — Andar 1"
	_floor1_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_floor1_button.tooltip_text = "Ir para a tela de combate neste andar."
	_floor1_button.pressed.connect(func() -> void: dungeon_requested.emit())

