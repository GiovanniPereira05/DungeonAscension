class_name CharacterSidebar
extends PanelContainer
## Barra lateral direita persistente com retrato, barras vitais, slots de equipamento e atalhos.

signal equipment_slot_selected(slot_type: ScreenIds.EquipSlot)
signal quick_navigate_requested(screen: ScreenIds.Screen)

@onready var _level_label: Label = $ScrollContainer/ContentVBox/HeaderPanel/HeaderVBox/LevelBuildRow/LevelLabel
@onready var _build_divider: Label = $ScrollContainer/ContentVBox/HeaderPanel/HeaderVBox/LevelBuildRow/Divider
@onready var _build_label: Label = $ScrollContainer/ContentVBox/HeaderPanel/HeaderVBox/LevelBuildRow/BuildLabel
@onready var _portrait_chest_layer: TextureRect = $ScrollContainer/ContentVBox/PortraitCenter/PortraitFrame/PortraitStack/ChestplateLayer
@onready var _portrait_helmet_layer: TextureRect = $ScrollContainer/ContentVBox/PortraitCenter/PortraitFrame/PortraitStack/HelmetLayer
@onready var _hp_bar: RpgStatBar = $ScrollContainer/ContentVBox/VitalsPanel/VitalsVBox/HpBar
@onready var _mp_bar: RpgStatBar = $ScrollContainer/ContentVBox/VitalsPanel/VitalsVBox/MpBar
@onready var _xp_bar: RpgStatBar = $ScrollContainer/ContentVBox/VitalsPanel/VitalsVBox/XpBar
@onready var _slots_container: VBoxContainer = $ScrollContainer/ContentVBox/EquipmentPanel/EquipVBox/SlotsContainer
@onready var _btn_inventory: Button = $ScrollContainer/ContentVBox/QuickAccessRow/InventoryQuickButton
@onready var _btn_map: Button = $ScrollContainer/ContentVBox/QuickAccessRow/MapQuickButton

var _slot_nodes: Dictionary = {}


func _ready() -> void:
	theme_type_variation = &"IronPanel"
	_configure_vitals()
	_configure_equipment_slots()
	_btn_inventory.pressed.connect(func() -> void: quick_navigate_requested.emit(ScreenIds.Screen.INVENTORY))
	_btn_map.pressed.connect(func() -> void: quick_navigate_requested.emit(ScreenIds.Screen.MAP))


func _configure_vitals() -> void:
	_hp_bar.stat_label = "HP"
	_hp_bar.bar_color = DarkFantasyTheme.COLOR_HP_CRIMSON
	_hp_bar.set_values(100, 100)

	_mp_bar.stat_label = "MP"
	_mp_bar.bar_color = DarkFantasyTheme.COLOR_MP_ARCANE
	_mp_bar.set_values(50, 50)

	_xp_bar.stat_label = "XP"
	_xp_bar.bar_color = DarkFantasyTheme.COLOR_XP_GOLD
	_xp_bar.set_values(0, 100)


func _configure_equipment_slots() -> void:
	var ordered_slots: Array[ScreenIds.EquipSlot] = [
		ScreenIds.EquipSlot.HELMET,
		ScreenIds.EquipSlot.MAIN_HAND,
		ScreenIds.EquipSlot.CHESTPLATE,
		ScreenIds.EquipSlot.OFF_HAND,
		ScreenIds.EquipSlot.BOOTS,
	]
	var children := _slots_container.get_children()
	for i in mini(ordered_slots.size(), children.size()):
		var slot_node := children[i] as EquipmentSlot
		if slot_node == null:
			continue
		var slot_type := ordered_slots[i]
		slot_node.slot_type = slot_type
		slot_node.slot_clicked.connect(_on_equipment_slot_clicked)
		_slot_nodes[slot_type] = slot_node


func update_character_summary(level: int, build_name: String, hp: float, max_hp: float, mp: float, max_mp: float, xp: float, max_xp: float) -> void:
	_level_label.text = "Nível %d" % level
	var has_build := not build_name.strip_edges().is_empty()
	_build_divider.visible = has_build
	_build_label.visible = has_build
	_build_label.text = "Build: %s" % build_name if has_build else ""
	_hp_bar.set_values(hp, max_hp)
	_mp_bar.set_values(mp, max_mp)
	_xp_bar.set_values(xp, max_xp)


func update_portrait_overlays(helmet_tex: Texture2D, chestplate_tex: Texture2D) -> void:
	_portrait_helmet_layer.texture = helmet_tex if helmet_tex != null else load("res://assets/sprites/character/portrait_helmet_none.png")
	_portrait_chest_layer.texture = chestplate_tex if chestplate_tex != null else load("res://assets/sprites/character/portrait_chest_none.png")


func set_equipment_slot_data(slot_type: ScreenIds.EquipSlot, item_data: Dictionary) -> void:
	if _slot_nodes.has(slot_type):
		(_slot_nodes[slot_type] as EquipmentSlot).set_equipped_item(item_data)


func _on_equipment_slot_clicked(slot_type: ScreenIds.EquipSlot) -> void:
	equipment_slot_selected.emit(slot_type)
