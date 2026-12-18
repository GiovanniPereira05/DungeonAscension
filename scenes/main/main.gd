class_name MainController
extends Control
## Cena principal responsável pela divisão 77%/23%, barra lateral persistente e navegação entre telas.

var _current_screen: ScreenIds.Screen = ScreenIds.Screen.DUNGEON
var _screens: Dictionary = {}

@onready var _nav_bar: NavBar = $RootMargin/SplitLayout/MainArea/NavBar
@onready var _sidebar: CharacterSidebar = $RootMargin/SplitLayout/CharacterSidebar
@onready var _dungeon_screen: DungeonScreen = $RootMargin/SplitLayout/MainArea/ScreenHost/DungeonScreen
@onready var _gathering_screen: GatheringScreen = $RootMargin/SplitLayout/MainArea/ScreenHost/GatheringScreen
@onready var _inventory_screen: InventoryScreen = $RootMargin/SplitLayout/MainArea/ScreenHost/InventoryScreen
@onready var _crafting_screen: CraftingScreen = $RootMargin/SplitLayout/MainArea/ScreenHost/CraftingScreen
@onready var _map_screen: MapScreen = $RootMargin/SplitLayout/MainArea/ScreenHost/MapScreen


func _ready() -> void:
	theme = DarkFantasyTheme.build_theme()
	_screens = {
		ScreenIds.Screen.DUNGEON: _dungeon_screen,
		ScreenIds.Screen.GATHERING: _gathering_screen,
		ScreenIds.Screen.INVENTORY: _inventory_screen,
		ScreenIds.Screen.CRAFTING: _crafting_screen,
		ScreenIds.Screen.MAP: _map_screen,
	}

	_nav_bar.screen_selected.connect(navigate_to)
	_sidebar.quick_navigate_requested.connect(navigate_to)
	_sidebar.equipment_slot_selected.connect(_on_sidebar_equipment_slot_selected)
	_map_screen.dungeon_requested.connect(navigate_to.bind(ScreenIds.Screen.DUNGEON))

	navigate_to(ScreenIds.Screen.DUNGEON)


func navigate_to(screen: ScreenIds.Screen) -> void:
	_current_screen = screen
	for key in _screens.keys():
		var node: Control = _screens[key]
		node.visible = (key == screen)
	_nav_bar.set_active_screen(screen)


func get_current_screen() -> ScreenIds.Screen:
	return _current_screen


func _on_sidebar_equipment_slot_selected(slot_type: ScreenIds.EquipSlot) -> void:
	navigate_to(ScreenIds.Screen.INVENTORY)
	_inventory_screen.apply_filter(ScreenIds.get_filter_for_equip_slot(slot_type))
