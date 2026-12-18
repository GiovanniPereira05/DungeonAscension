class_name CraftingScreen
extends VBoxContainer
## Estrutura visual inicial da tela de Crafting (começa bloqueada até libertar o ferreiro).

enum CraftingTab {
	FORGE,
	ALCHEMY,
	ENHANCEMENT,
}

const TAB_DESCRIPTIONS := {
	CraftingTab.FORGE: {
		"title": "Forja — Armas, Escudos, Armaduras e Botas",
		"body": "Receitas de equipamentos forjados com ouro e materiais coletados. Cada receita validará estoque e ouro antes da fabricação.",
	},
	CraftingTab.ALCHEMY: {
		"title": "Alquimia — Poções de Vida, Mana e Antídotos",
		"body": "Preparo de consumíveis alquímicos a partir de ervas e ouro para sustentar a subida nos andares.",
	},
	CraftingTab.ENHANCEMENT: {
		"title": "Aprimoramento — Melhoria Progressiva (+1, +2, ...)",
		"body": "Reforço de equipamentos existentes com custos progressivos de materiais e ouro.",
	},
}

var _tab_group: ButtonGroup = ButtonGroup.new()

@onready var _tab_row: HBoxContainer = $TabBar/TabRow
@onready var _tab_title: Label = $WorkspacePanel/WorkspaceVBox/TabContentCard/CardVBox/TabTitle
@onready var _tab_body: Label = $WorkspacePanel/WorkspaceVBox/TabContentCard/CardVBox/TabBody
@onready var _lock_banner: PanelContainer = $LockBanner


func _ready() -> void:
	_lock_banner.theme_type_variation = &"IronPanel"
	_build_tabs()
	_select_tab(CraftingTab.FORGE)


func _build_tabs() -> void:
	var tabs := [
		[CraftingTab.FORGE, "Forja"],
		[CraftingTab.ALCHEMY, "Alquimia"],
		[CraftingTab.ENHANCEMENT, "Aprimoramento"],
	]
	for entry in tabs:
		var tab_id: CraftingTab = entry[0]
		var label_text: String = entry[1]
		var btn := Button.new()
		btn.text = label_text
		btn.toggle_mode = true
		btn.button_group = _tab_group
		btn.theme_type_variation = &"NavTabButton"
		btn.custom_minimum_size = Vector2(150, 36)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.pressed.connect(_select_tab.bind(tab_id))
		_tab_row.add_child(btn)
		if tab_id == CraftingTab.FORGE:
			btn.set_pressed_no_signal(true)


func _select_tab(tab_id: CraftingTab) -> void:
	var info: Dictionary = TAB_DESCRIPTIONS[tab_id]
	_tab_title.text = info["title"]
	_tab_body.text = info["body"]
