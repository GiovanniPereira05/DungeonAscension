class_name ScreenIds
extends RefCounted
## Identificadores centrais de navegação, slots, filtros e raridades.

enum Screen {
	DUNGEON,
	GATHERING,
	INVENTORY,
	CRAFTING,
	MAP,
}

enum EquipSlot {
	HELMET,
	MAIN_HAND,
	CHESTPLATE,
	OFF_HAND,
	BOOTS,
}

enum InventoryFilter {
	ALL,
	WEAPONS,
	SHIELDS,
	ARMOR,
	ACCESSORIES,
	CONSUMABLES,
	MATERIALS,
}

enum Rarity {
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY,
}

const SCREEN_ORDER: Array[Screen] = [
	Screen.DUNGEON,
	Screen.GATHERING,
	Screen.INVENTORY,
	Screen.CRAFTING,
	Screen.MAP,
]

const SCREEN_META := {
	Screen.DUNGEON: {
		"title": "Dungeon",
		"icon": "res://assets/sprites/ui/icon_dungeon.png",
	},
	Screen.GATHERING: {
		"title": "Gathering",
		"icon": "res://assets/sprites/ui/icon_gathering.png",
	},
	Screen.INVENTORY: {
		"title": "Inventory",
		"icon": "res://assets/sprites/ui/icon_inventory.png",
	},
	Screen.CRAFTING: {
		"title": "Crafting",
		"icon": "res://assets/sprites/ui/icon_crafting.png",
	},
	Screen.MAP: {
		"title": "Map",
		"icon": "res://assets/sprites/ui/icon_map.png",
	},
}

const EQUIP_SLOT_META := {
	EquipSlot.HELMET: {
		"label": "Capacete",
		"empty_icon": "res://assets/sprites/equipment/slot_helmet.png",
		"filter": InventoryFilter.ARMOR,
	},
	EquipSlot.MAIN_HAND: {
		"label": "Mão Principal",
		"empty_icon": "res://assets/sprites/equipment/slot_main_hand.png",
		"filter": InventoryFilter.WEAPONS,
	},
	EquipSlot.CHESTPLATE: {
		"label": "Peitoral",
		"empty_icon": "res://assets/sprites/equipment/slot_chestplate.png",
		"filter": InventoryFilter.ARMOR,
	},
	EquipSlot.OFF_HAND: {
		"label": "Mão Secundária",
		"empty_icon": "res://assets/sprites/equipment/slot_off_hand.png",
		"filter": InventoryFilter.SHIELDS,
	},
	EquipSlot.BOOTS: {
		"label": "Sapatos",
		"empty_icon": "res://assets/sprites/equipment/slot_boots.png",
		"filter": InventoryFilter.ARMOR,
	},
}

const INVENTORY_FILTER_LABELS := {
	InventoryFilter.ALL: "Todos",
	InventoryFilter.WEAPONS: "Armas",
	InventoryFilter.SHIELDS: "Escudos",
	InventoryFilter.ARMOR: "Armaduras",
	InventoryFilter.ACCESSORIES: "Acessórios",
	InventoryFilter.CONSUMABLES: "Consumíveis",
	InventoryFilter.MATERIALS: "Materiais",
}

const RARITY_META := {
	Rarity.COMMON: {
		"label": "Comum",
		"color": Color("#9aa0a6"),
	},
	Rarity.UNCOMMON: {
		"label": "Incomum",
		"color": Color("#4ea854"),
	},
	Rarity.RARE: {
		"label": "Raro",
		"color": Color("#3d85c6"),
	},
	Rarity.EPIC: {
		"label": "Épico",
		"color": Color("#8e44ad"),
	},
	Rarity.LEGENDARY: {
		"label": "Lendário",
		"color": Color("#d4af37"),
	},
}


static func get_screen_title(screen: Screen) -> String:
	return SCREEN_META[screen]["title"]


static func get_screen_icon_path(screen: Screen) -> String:
	return SCREEN_META[screen]["icon"]


static func get_equip_slot_label(slot: EquipSlot) -> String:
	return EQUIP_SLOT_META[slot]["label"]


static func get_equip_slot_empty_icon(slot: EquipSlot) -> String:
	return EQUIP_SLOT_META[slot]["empty_icon"]


static func get_filter_for_equip_slot(slot: EquipSlot) -> InventoryFilter:
	return EQUIP_SLOT_META[slot]["filter"]


static func get_inventory_filter_label(filter_id: InventoryFilter) -> String:
	return INVENTORY_FILTER_LABELS[filter_id]


static func get_rarity_label(rarity: Rarity) -> String:
	return RARITY_META[rarity]["label"]


static func get_rarity_color(rarity: Rarity) -> Color:
	return RARITY_META[rarity]["color"]
