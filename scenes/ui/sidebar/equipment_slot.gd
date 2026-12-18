class_name EquipmentSlot
extends Button
## Slot de equipamento interativo com ícone próprio, tooltip detalhada e acesso ao inventário.

signal slot_clicked(slot_type: ScreenIds.EquipSlot)

@export var slot_type: ScreenIds.EquipSlot = ScreenIds.EquipSlot.HELMET:
	set(value):
		slot_type = value
		_refresh_view()

var _equipped_data: Dictionary = {}

@onready var _icon_rect: TextureRect = $MarginContainer/HBoxContainer/IconFrame/IconRect
@onready var _slot_label: Label = $MarginContainer/HBoxContainer/InfoVBox/SlotNameLabel
@onready var _item_label: Label = $MarginContainer/HBoxContainer/InfoVBox/ItemNameLabel
@onready var _rarity_bar: ColorRect = $RarityIndicator


func _ready() -> void:
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	pressed.connect(_on_pressed)
	tooltip_text = "Clique para abrir no inventário"
	_refresh_view()


func set_equipped_item(item_data: Dictionary) -> void:
	_equipped_data = item_data.duplicate(true)
	_refresh_view()


func clear_slot() -> void:
	_equipped_data.clear()
	_refresh_view()


func _refresh_view() -> void:
	if not is_node_ready():
		return

	_slot_label.text = ScreenIds.get_equip_slot_label(slot_type)

	if _equipped_data.is_empty():
		_icon_rect.texture = load(ScreenIds.get_equip_slot_empty_icon(slot_type))
		_icon_rect.modulate = Color(0.75, 0.72, 0.78, 0.75)
		_item_label.text = "Vazio"
		_item_label.add_theme_color_override("font_color", DarkFantasyTheme.COLOR_TEXT_MUTED)
		_rarity_bar.color = Color("#342f3c")
		return

	var icon_path: String = _equipped_data.get("icon_path", ScreenIds.get_equip_slot_empty_icon(slot_type))
	_icon_rect.texture = load(icon_path)
	_icon_rect.modulate = Color.WHITE

	var rarity: ScreenIds.Rarity = _equipped_data.get("rarity", ScreenIds.Rarity.COMMON)
	var rarity_color: Color = ScreenIds.get_rarity_color(rarity)
	_item_label.text = str(_equipped_data.get("name", "Item"))
	_item_label.add_theme_color_override("font_color", rarity_color)
	_rarity_bar.color = rarity_color


func _make_custom_tooltip(_for_text: String) -> Object:
	var panel := PanelContainer.new()
	panel.theme_type_variation = &"IronPanel"
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 4)
	panel.add_child(vbox)

	var title := Label.new()
	var slot_title := ScreenIds.get_equip_slot_label(slot_type)
	if _equipped_data.is_empty():
		title.text = "%s — Vazio" % slot_title
		title.add_theme_color_override("font_color", DarkFantasyTheme.COLOR_GOLD_AGED)
		vbox.add_child(title)

		var hint := Label.new()
		hint.text = "Clique para inspecionar %s no inventário." % slot_title.to_lower()
		hint.add_theme_color_override("font_color", DarkFantasyTheme.COLOR_TEXT_MUTED)
		vbox.add_child(hint)
		return panel

	var rarity: ScreenIds.Rarity = _equipped_data.get("rarity", ScreenIds.Rarity.COMMON)
	title.text = str(_equipped_data.get("name", slot_title))
	title.add_theme_color_override("font_color", ScreenIds.get_rarity_color(rarity))
	vbox.add_child(title)

	var rarity_lbl := Label.new()
	rarity_lbl.text = "Raridade: %s (%s)" % [ScreenIds.get_rarity_label(rarity), slot_title]
	rarity_lbl.add_theme_color_override("font_color", DarkFantasyTheme.COLOR_TEXT_MUTED)
	vbox.add_child(rarity_lbl)

	var attrs: PackedStringArray = _equipped_data.get("attributes", PackedStringArray())
	if not attrs.is_empty():
		var attr_lbl := Label.new()
		attr_lbl.text = "Atributos: " + ", ".join(attrs)
		vbox.add_child(attr_lbl)

	var effects: String = str(_equipped_data.get("effects", ""))
	if not effects.is_empty():
		var eff_lbl := Label.new()
		eff_lbl.text = "Efeito: " + effects
		eff_lbl.add_theme_color_override("font_color", DarkFantasyTheme.COLOR_GOLD_BRIGHT)
		vbox.add_child(eff_lbl)

	return panel


func _on_pressed() -> void:
	slot_clicked.emit(slot_type)
