class_name DungeonScreen
extends VBoxContainer
## Estrutura visual inicial da tela de Dungeon (combate será implementado na Etapa 4).

@onready var _region_label: Label = $TopHeader/HeaderRow/LocationVBox/RegionLabel
@onready var _floor_label: Label = $TopHeader/HeaderRow/LocationVBox/FloorLabel
@onready var _encounter_bar: ProgressBar = $TopHeader/HeaderRow/ProgressVBox/EncounterBar
@onready var _encounter_label: Label = $TopHeader/HeaderRow/ProgressVBox/EncounterLabel
@onready var _boss_button: Button = $TopHeader/HeaderRow/BossButton
@onready var _enemy_name_label: Label = $ArenaPanel/ArenaOverlay/EnemyColumn/EnemyNameLabel
@onready var _enemy_hp_bar: RpgStatBar = $ArenaPanel/ArenaOverlay/EnemyColumn/EnemyHpBar
@onready var _combat_log_list: VBoxContainer = $BottomSplit/CombatLogPanel/LogVBox/LogLines


func _ready() -> void:
	_setup_initial_layout()


func _setup_initial_layout() -> void:
	_region_label.text = "Fosso dos Carcereiros"
	_floor_label.text = "Andar 1"
	_encounter_bar.max_value = 10
	_encounter_bar.value = 0
	_encounter_bar.add_theme_stylebox_override("background", DarkFantasyTheme.make_bar_bg())
	_encounter_bar.add_theme_stylebox_override("fill", DarkFantasyTheme.make_bar_fill(DarkFantasyTheme.COLOR_XP_GOLD))
	_encounter_label.text = "Encontros: 0 / 10"
	_boss_button.disabled = true
	_boss_button.tooltip_text = "Disponível após concluir os encontros do andar."

	_enemy_name_label.text = "Carcereiro Esquelético (Prévia)"
	_enemy_hp_bar.stat_label = "HP"
	_enemy_hp_bar.bar_color = DarkFantasyTheme.COLOR_HP_CRIMSON
	_enemy_hp_bar.set_values(100, 100)

	for i in range(6):
		var line := Label.new()
		line.theme_type_variation = &"MutedLabel"
		line.text = "— Aguardando início do combate..." if i == 0 else "—"
		_combat_log_list.add_child(line)
