class_name DarkFantasyTheme
extends RefCounted
## Constrói e fornece estilos Dark Fantasy Pixel Art consistentes para toda a UI.

const COLOR_BG_OBSIDIAN := Color("#0c0b0e")
const COLOR_STONE_DARK := Color("#1a181e")
const COLOR_IRON_BORDER := Color("#45404d")
const COLOR_GOLD_AGED := Color("#c8a253")
const COLOR_GOLD_BRIGHT := Color("#e3c778")
const COLOR_TEXT_PARCHMENT := Color("#dcd1b8")
const COLOR_TEXT_MUTED := Color("#9a8e78")
const COLOR_HP_CRIMSON := Color("#9e2a33")
const COLOR_MP_ARCANE := Color("#2e6194")
const COLOR_XP_GOLD := Color("#b88e3a")


static func make_ninepatch_style(texture_path: String, margin: int = 6, content_pad_h: int = 10, content_pad_v: int = 8) -> StyleBoxTexture:
	var style := StyleBoxTexture.new()
	var tex: Texture2D = load(texture_path)
	style.texture = tex
	style.texture_margin_left = margin
	style.texture_margin_top = margin
	style.texture_margin_right = margin
	style.texture_margin_bottom = margin
	style.content_margin_left = content_pad_h
	style.content_margin_top = content_pad_v
	style.content_margin_right = content_pad_h
	style.content_margin_bottom = content_pad_v
	style.axis_stretch_horizontal = StyleBoxTexture.AXIS_STRETCH_MODE_TILE
	style.axis_stretch_vertical = StyleBoxTexture.AXIS_STRETCH_MODE_TILE
	return style


static func make_bar_fill(color: Color) -> StyleBoxFlat:
	var fill := StyleBoxFlat.new()
	fill.bg_color = color
	fill.border_width_top = 1
	fill.border_color = color.lightened(0.25)
	fill.corner_radius_top_left = 0
	fill.corner_radius_top_right = 0
	fill.corner_radius_bottom_left = 0
	fill.corner_radius_bottom_right = 0
	return fill


static func make_bar_bg() -> StyleBoxFlat:
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color("#0c0a0e")
	bg.border_width_left = 2
	bg.border_width_top = 2
	bg.border_width_right = 2
	bg.border_width_bottom = 2
	bg.border_color = Color("#3a3442")
	return bg


static func create_rpg_font(weight: int = 500) -> SystemFont:
	var font := SystemFont.new()
	font.font_names = PackedStringArray([
		"Palatino Linotype",
		"Constantia",
		"Georgia",
		"Liberation Serif",
		"serif",
	])
	font.font_weight = weight
	font.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	return font


static func build_theme() -> Theme:
	var theme := Theme.new()
	var rpg_font := create_rpg_font(500)
	var rpg_font_bold := create_rpg_font(700)
	theme.default_font = rpg_font
	theme.default_font_size = 16

	var stone_panel := make_ninepatch_style("res://assets/sprites/ui/panel_stone.png", 6, 12, 10)
	var iron_panel := make_ninepatch_style("res://assets/sprites/ui/panel_iron.png", 6, 10, 8)
	var parchment_panel := make_ninepatch_style("res://assets/sprites/ui/panel_parchment.png", 6, 12, 10)

	var btn_normal := make_ninepatch_style("res://assets/sprites/ui/button_normal.png", 6, 12, 7)
	var btn_hover := make_ninepatch_style("res://assets/sprites/ui/button_hover.png", 6, 12, 7)
	var btn_pressed := make_ninepatch_style("res://assets/sprites/ui/button_pressed.png", 6, 12, 7)
	var btn_active := make_ninepatch_style("res://assets/sprites/ui/button_active.png", 6, 12, 7)
	var btn_disabled := make_ninepatch_style("res://assets/sprites/ui/button_normal.png", 6, 12, 7)
	btn_disabled.modulate_color = Color(0.55, 0.52, 0.58, 0.75)

	# PanelContainer default = stone
	theme.set_stylebox("panel", "PanelContainer", stone_panel)
	theme.set_type_variation("IronPanel", "PanelContainer")
	theme.set_stylebox("panel", "IronPanel", iron_panel)
	theme.set_type_variation("ParchmentPanel", "PanelContainer")
	theme.set_stylebox("panel", "ParchmentPanel", parchment_panel)

	# Button styling
	theme.set_stylebox("normal", "Button", btn_normal)
	theme.set_stylebox("hover", "Button", btn_hover)
	theme.set_stylebox("pressed", "Button", btn_pressed)
	theme.set_stylebox("focus", "Button", btn_hover)
	theme.set_stylebox("disabled", "Button", btn_disabled)
	theme.set_color("font_color", "Button", COLOR_TEXT_PARCHMENT)
	theme.set_color("font_hover_color", "Button", COLOR_GOLD_BRIGHT)
	theme.set_color("font_pressed_color", "Button", COLOR_GOLD_AGED)
	theme.set_color("font_disabled_color", "Button", Color("#6a6258"))
	theme.set_color("font_outline_color", "Button", Color("#08070a"))
	theme.set_constant("outline_size", "Button", 2)
	theme.set_font_size("font_size", "Button", 15)

	# ActiveTabButton variation (for pressed/active tab state)
	theme.set_type_variation("NavTabButton", "Button")
	theme.set_stylebox("normal", "NavTabButton", btn_normal)
	theme.set_stylebox("hover", "NavTabButton", btn_hover)
	theme.set_stylebox("pressed", "NavTabButton", btn_active)
	theme.set_stylebox("focus", "NavTabButton", btn_active)
	theme.set_font("font", "NavTabButton", rpg_font_bold)
	theme.set_font_size("font_size", "NavTabButton", 16)
	theme.set_color("font_pressed_color", "NavTabButton", COLOR_GOLD_BRIGHT)

	# Labels
	theme.set_color("font_color", "Label", COLOR_TEXT_PARCHMENT)
	theme.set_color("font_shadow_color", "Label", Color(0.04, 0.03, 0.05, 0.85))
	theme.set_constant("shadow_offset_x", "Label", 1)
	theme.set_constant("shadow_offset_y", "Label", 1)

	theme.set_type_variation("SectionTitle", "Label")
	theme.set_font("font", "SectionTitle", rpg_font_bold)
	theme.set_color("font_color", "SectionTitle", COLOR_GOLD_AGED)
	theme.set_font_size("font_size", "SectionTitle", 19)

	theme.set_type_variation("MutedLabel", "Label")
	theme.set_color("font_color", "MutedLabel", COLOR_TEXT_MUTED)
	theme.set_font_size("font_size", "MutedLabel", 14)

	# TooltipPanel
	theme.set_stylebox("panel", "TooltipPanel", iron_panel)
	theme.set_color("font_color", "TooltipLabel", COLOR_TEXT_PARCHMENT)

	# ProgressBar
	theme.set_stylebox("background", "ProgressBar", make_bar_bg())
	theme.set_stylebox("fill", "ProgressBar", make_bar_fill(COLOR_HP_CRIMSON))

	return theme
