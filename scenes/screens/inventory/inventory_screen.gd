class_name InventoryScreen
extends VBoxContainer
## Estrutura visual inicial da tela de Inventory (dados reais serão integrados na Etapa 3).

const FILTER_ORDER: Array[ScreenIds.InventoryFilter] = [
	ScreenIds.InventoryFilter.ALL,
	ScreenIds.InventoryFilter.WEAPONS,
	ScreenIds.InventoryFilter.SHIELDS,
	ScreenIds.InventoryFilter.ARMOR,
	ScreenIds.InventoryFilter.ACCESSORIES,
	ScreenIds.InventoryFilter.CONSUMABLES,
	ScreenIds.InventoryFilter.MATERIALS,
]

var _active_filter: ScreenIds.InventoryFilter = ScreenIds.InventoryFilter.ALL
var _filter_buttons: Dictionary = {}
var _filter_group: ButtonGroup = ButtonGroup.new()

@onready var _filter_row: HBoxContainer = $FilterBar/FilterRow
@onready var _grid_container: GridContainer = $MainSplit/GridPanel/GridVBox/ScrollContainer/ItemGrid
@onready var _active_filter_label: Label = $MainSplit/GridPanel/GridVBox/GridHeaderRow/ActiveFilterLabel
@onready var _rarity_legend: HBoxContainer = $MainSplit/InspectPanel/InspectVBox/RarityLegend


func _ready() -> void:
	_build_filter_buttons()
	_build_placeholder_grid()
	_build_rarity_legend()
	apply_filter(ScreenIds.InventoryFilter.ALL)


func _build_filter_buttons() -> void:
	for child in _filter_row.get_children():
		child.queue_free()
	_filter_buttons.clear()

	for filter_id in FILTER_ORDER:
		var btn := Button.new()
		btn.text = ScreenIds.get_inventory_filter_label(filter_id)
		btn.toggle_mode = true
		btn.button_group = _filter_group
		btn.theme_type_variation = &"NavTabButton"
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.custom_minimum_size = Vector2(0, 34)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.pressed.connect(apply_filter.bind(filter_id))
		_filter_row.add_child(btn)
		_filter_buttons[filter_id] = btn


func _build_placeholder_grid() -> void:
	for child in _grid_container.get_children():
		child.queue_free()

	var slot_tex: Texture2D = load("res://assets/sprites/ui/slot_frame.png")
	for _i in range(24):
		var slot_box := NinePatchRect.new()
		slot_box.custom_minimum_size = Vector2(64, 64)
		slot_box.texture = slot_tex
		slot_box.patch_margin_left = 6
		slot_box.patch_margin_top = 6
		slot_box.patch_margin_right = 6
		slot_box.patch_margin_bottom = 6
		_grid_container.add_child(slot_box)


func _build_rarity_legend() -> void:
	for child in _rarity_legend.get_children():
		child.queue_free()

	for rarity in [
		ScreenIds.Rarity.COMMON,
		ScreenIds.Rarity.UNCOMMON,
		ScreenIds.Rarity.RARE,
		ScreenIds.Rarity.EPIC,
		ScreenIds.Rarity.LEGENDARY,
	]:
		var lbl := Label.new()
		lbl.text = ScreenIds.get_rarity_label(rarity)
		lbl.add_theme_color_override("font_color", ScreenIds.get_rarity_color(rarity))
		lbl.add_theme_font_size_override("font_size", 12)
		_rarity_legend.add_child(lbl)


func apply_filter(filter_id: ScreenIds.InventoryFilter) -> void:
	_active_filter = filter_id
	if _filter_buttons.has(filter_id):
		(_filter_buttons[filter_id] as Button).set_pressed_no_signal(true)
	_active_filter_label.text = "Filtro: %s" % ScreenIds.get_inventory_filter_label(filter_id)
