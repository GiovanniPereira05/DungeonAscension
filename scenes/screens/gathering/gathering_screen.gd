class_name GatheringScreen
extends VBoxContainer
## Estrutura visual inicial da tela de Gathering (coleta funcional será integrada na Etapa 6).

const CATEGORY_RESOURCES := {
	"Madeira": [
		{"name": "Carvalho", "tier": "T1", "req_level": 1},
		{"name": "Bétula", "tier": "T2", "req_level": 5},
		{"name": "Carvalho Negro", "tier": "T3", "req_level": 12},
	],
	"Minério": [
		{"name": "Ferro Bruto", "tier": "T1", "req_level": 1},
		{"name": "Aço Sombrio", "tier": "T2", "req_level": 6},
		{"name": "Obsidiana", "tier": "T3", "req_level": 14},
	],
	"Ervas": [
		{"name": "Musgo Cinzento", "tier": "T1", "req_level": 1},
		{"name": "Raiz de Sangue", "tier": "T2", "req_level": 4},
		{"name": "Flor de Cinzas", "tier": "T3", "req_level": 10},
	],
}

var _current_category: String = "Madeira"
var _selected_index: int = 0
var _category_group: ButtonGroup = ButtonGroup.new()

@onready var _cat_buttons_row: HBoxContainer = $CategoryBar/CategoryRow
@onready var _featured_name: Label = $ContentSplit/FeaturedPanel/FeaturedVBox/FeaturedName
@onready var _featured_tier: Label = $ContentSplit/FeaturedPanel/FeaturedVBox/FeaturedMetaRow/TierLabel
@onready var _featured_req: Label = $ContentSplit/FeaturedPanel/FeaturedVBox/FeaturedMetaRow/ReqLevelLabel
@onready var _featured_stock: Label = $ContentSplit/FeaturedPanel/FeaturedVBox/StockLabel
@onready var _gather_button: Button = $ContentSplit/FeaturedPanel/FeaturedVBox/GatherButton
@onready var _resource_list: VBoxContainer = $ContentSplit/ListPanel/ListVBox/ResourceList


func _ready() -> void:
	_build_category_tabs()
	_select_category("Madeira")


func _build_category_tabs() -> void:
	for child in _cat_buttons_row.get_children():
		child.queue_free()

	for category_name in CATEGORY_RESOURCES.keys():
		var btn := Button.new()
		btn.text = category_name
		btn.toggle_mode = true
		btn.button_group = _category_group
		btn.theme_type_variation = &"NavTabButton"
		btn.custom_minimum_size = Vector2(130, 36)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.pressed.connect(_select_category.bind(category_name))
		_cat_buttons_row.add_child(btn)
		if category_name == _current_category:
			btn.set_pressed_no_signal(true)


func _select_category(category_name: String) -> void:
	_current_category = category_name
	_selected_index = 0
	_rebuild_resource_list()
	_refresh_featured()


func _rebuild_resource_list() -> void:
	for child in _resource_list.get_children():
		child.queue_free()

	var items: Array = CATEGORY_RESOURCES[_current_category]
	for i in items.size():
		var res_info: Dictionary = items[i]
		var btn := Button.new()
		btn.text = "%s (%s) — Nível de Coleta %d" % [res_info["name"], res_info["tier"], res_info["req_level"]]
		btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
		btn.custom_minimum_size = Vector2(0, 44)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.pressed.connect(_select_resource.bind(i))
		_resource_list.add_child(btn)


func _select_resource(index: int) -> void:
	_selected_index = index
	_refresh_featured()


func _refresh_featured() -> void:
	var items: Array = CATEGORY_RESOURCES[_current_category]
	var res_info: Dictionary = items[_selected_index]
	_featured_name.text = "%s (%s)" % [res_info["name"], _current_category]
	_featured_tier.text = "Tier: %s" % res_info["tier"]
	_featured_req.text = "Nível Necessário: %d" % res_info["req_level"]
	_featured_stock.text = "Estoque Atual: 0  |  Obtido por clique: +1"
	_gather_button.disabled = true
	_gather_button.tooltip_text = "Coleta ativa será implementada na Etapa 6 (após Estado do Jogador e Inventário)."
