extends SceneTree
## Teste automatizado da Etapa 1: layout 77/23, barra lateral persistente e navegação entre telas.

var _failures: PackedStringArray = PackedStringArray()


func _init() -> void:
	call_deferred("_run_tests")


func _assert(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
		push_error("FALHA: " + message)


func _run_tests() -> void:
	var main_scene: PackedScene = load("res://scenes/main/main.tscn")
	_assert(main_scene != null, "main.tscn deve carregar corretamente.")
	if main_scene == null:
		_finish()
		return

	var main: MainController = main_scene.instantiate()
	root.add_child(main)
	await process_frame
	await process_frame

	# 1. Verifica proporção 77% / 23% e visibilidade inicial
	var main_area: Control = main.get_node("RootMargin/SplitLayout/MainArea")
	var sidebar: CharacterSidebar = main.get_node("RootMargin/SplitLayout/CharacterSidebar")
	_assert(is_equal_approx(main_area.size_flags_stretch_ratio, 77.0), "MainArea stretch ratio deve ser 77.0.")
	_assert(is_equal_approx(sidebar.size_flags_stretch_ratio, 23.0), "CharacterSidebar stretch ratio deve ser 23.0.")
	_assert(sidebar.visible, "Barra lateral deve estar visível inicialmente.")
	_assert(main.get_current_screen() == ScreenIds.Screen.DUNGEON, "Tela inicial deve ser Dungeon.")

	# 2. Verifica navegação por botões da NavBar
	var nav_bar: NavBar = main.get_node("RootMargin/SplitLayout/MainArea/NavBar")
	var tab_container: HBoxContainer = nav_bar.get_node("TabContainer")
	_assert(tab_container.get_child_count() == 5, "NavBar deve possuir 5 botões de tela.")

	var screen_nodes := {
		ScreenIds.Screen.DUNGEON: main.get_node("RootMargin/SplitLayout/MainArea/ScreenHost/DungeonScreen"),
		ScreenIds.Screen.GATHERING: main.get_node("RootMargin/SplitLayout/MainArea/ScreenHost/GatheringScreen"),
		ScreenIds.Screen.INVENTORY: main.get_node("RootMargin/SplitLayout/MainArea/ScreenHost/InventoryScreen"),
		ScreenIds.Screen.CRAFTING: main.get_node("RootMargin/SplitLayout/MainArea/ScreenHost/CraftingScreen"),
		ScreenIds.Screen.MAP: main.get_node("RootMargin/SplitLayout/MainArea/ScreenHost/MapScreen"),
	}

	for i in ScreenIds.SCREEN_ORDER.size():
		var target_screen: ScreenIds.Screen = ScreenIds.SCREEN_ORDER[i]
		var btn := tab_container.get_child(i) as Button
		btn.pressed.emit()
		await process_frame
		_assert(main.get_current_screen() == target_screen, "Navegação falhou para " + ScreenIds.get_screen_title(target_screen))
		_assert(sidebar.visible, "Sidebar deve permanecer visível em " + ScreenIds.get_screen_title(target_screen))
		for s in screen_nodes.keys():
			var node: Control = screen_nodes[s]
			_assert(node.visible == (s == target_screen), "Somente a tela ativa deve estar visível.")

	# 3. Verifica botões rápidos da Sidebar (Inventário e Mapa)
	var quick_map: Button = sidebar.get_node("ScrollContainer/ContentVBox/QuickAccessRow/MapQuickButton")
	var quick_inv: Button = sidebar.get_node("ScrollContainer/ContentVBox/QuickAccessRow/InventoryQuickButton")
	quick_map.pressed.emit()
	await process_frame
	_assert(main.get_current_screen() == ScreenIds.Screen.MAP, "Atalho Mapa da sidebar deve navegar para Map.")

	quick_inv.pressed.emit()
	await process_frame
	_assert(main.get_current_screen() == ScreenIds.Screen.INVENTORY, "Atalho Inventário da sidebar deve navegar para Inventory.")

	# 4. Verifica clique em slot de equipamento -> Inventory + filtro correspondente
	var inv_screen: InventoryScreen = screen_nodes[ScreenIds.Screen.INVENTORY]
	var slots_container: VBoxContainer = sidebar.get_node("ScrollContainer/ContentVBox/EquipmentPanel/EquipVBox/SlotsContainer")
	var main_hand_slot := slots_container.get_node("MainHandSlot") as EquipmentSlot
	main.navigate_to(ScreenIds.Screen.DUNGEON)
	await process_frame
	main_hand_slot.pressed.emit()
	await process_frame
	_assert(main.get_current_screen() == ScreenIds.Screen.INVENTORY, "Clicar em slot de equipamento deve abrir Inventory.")
	var filter_label: Label = inv_screen.get_node("MainSplit/GridPanel/GridVBox/GridHeaderRow/ActiveFilterLabel")
	_assert(filter_label.text == "Filtro: Armas", "Clicar em Mão Principal deve aplicar filtro Armas.")

	# 5. Verifica navegação nas sub-abas de Gathering e Crafting
	var gathering_screen: GatheringScreen = screen_nodes[ScreenIds.Screen.GATHERING]
	var cat_row: HBoxContainer = gathering_screen.get_node("CategoryBar/CategoryRow")
	_assert(cat_row.get_child_count() == 3, "Gathering deve possuir 3 categorias.")
	(cat_row.get_child(1) as Button).pressed.emit()
	await process_frame
	var feat_name: Label = gathering_screen.get_node("ContentSplit/FeaturedPanel/FeaturedVBox/FeaturedName")
	_assert(feat_name.text.contains("Minério"), "Categoria Minério deve atualizar recurso em destaque.")

	var crafting_screen: CraftingScreen = screen_nodes[ScreenIds.Screen.CRAFTING]
	var craft_tabs: HBoxContainer = crafting_screen.get_node("TabBar/TabRow")
	_assert(craft_tabs.get_child_count() == 3, "Crafting deve possuir 3 abas (Forja, Alquimia, Aprimoramento).")
	(craft_tabs.get_child(1) as Button).pressed.emit()
	await process_frame
	var craft_title: Label = crafting_screen.get_node("WorkspacePanel/WorkspaceVBox/TabContentCard/CardVBox/TabTitle")
	_assert(craft_title.text.contains("Alquimia"), "Aba Alquimia deve atualizar o conteúdo exibido.")

	# 6. Verifica retorno do botão do andar atual no Map para Dungeon
	var map_screen: MapScreen = screen_nodes[ScreenIds.Screen.MAP]
	var floor1_btn: Button = map_screen.get_node("TowerScroll/VerticalColumn/PrisonersPitCard/PitVBox/FloorsRow/Floor1Button")
	floor1_btn.pressed.emit()
	await process_frame
	_assert(main.get_current_screen() == ScreenIds.Screen.DUNGEON, "Botão Andar 1 no Mapa deve retornar para Dungeon.")

	main.queue_free()
	await process_frame
	_finish()


func _finish() -> void:
	if _failures.is_empty():
		print("TEST_UI_NAVIGATION: TODOS OS TESTES PASSARAM.")
		quit(0)
	else:
		printerr("TEST_UI_NAVIGATION: %d FALHA(S)." % _failures.size())
		quit(1)
