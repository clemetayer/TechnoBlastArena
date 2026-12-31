extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var menus


##### SETUP #####
func before_each():
	menus = add_child_autofree(
		load("res://Scenes/UI/PlayerCustomizationMenu/PlayerCustomizationMenus/menus.tscn").instantiate()
	)


##### TESTS #####
func test_refresh_presets():
	# given
	var presets = double(load("res://Scenes/UI/PlayerCustomizationMenu/PresetsMenu/presets.gd")).new()
	stub(presets, "refresh").to_do_nothing()
	menus.menus["preset_selection"] = presets
	# when
	menus.refresh_presets()
	# then
	assert_called(presets, "refresh")


func test_set_primary_weapon_data():
	# given
	var item_grid = double(
		load("res://Scenes/UI/PlayerCustomizationMenu/ItemsGridMenu/items_grid_menu.gd")
	).new()
	stub(item_grid, "set_items").to_do_nothing()
	menus.menus["primary_weapon"] = item_grid
	# when
	menus._set_primary_weapon_data()
	# then
	assert_called(item_grid, "set_items")


func test_open_preset_selection():
	# when
	menus.open_preset_selection()
	# then
	assert_true(menus.visible)
	assert_true(menus.menus.preset_selection.visible)


func test_open_primary_weapon_grid():
	# when
	menus.open_primary_weapon()
	# then
	assert_true(menus.visible)
	assert_true(menus.menus.primary_weapon.visible)


func test_open_elimination_text_menu():
	# when
	menus.open_elimination_text()
	# then
	assert_true(menus.visible)
	assert_true(menus.menus.elimination_text.visible)


func test_open_eyes_selection_menu():
	# when
	menus.open_eyes_selection()
	# then
	assert_true(menus.visible)
	assert_true(menus.menus.eyes_selection.visible)


func test_open_mouth_selection_menu():
	# when
	menus.open_mouth_selection()
	# then
	assert_true(menus.visible)
	assert_true(menus.menus.mouth_selection.visible)


func test_open_save_preset():
	# when
	menus.open_save_preset()
	# then
	assert_true(menus.visible)
	assert_true(menus.menus.save_preset.visible)


func test_select_preset():
	# given
	var selected_preset := PlayerConfig.new()
	watch_signals(menus)
	# when
	menus.open_preset_selection()
	menus.menus.preset_selection.preset_selected.emit(selected_preset)
	# then
	assert_signal_emitted_with_parameters(menus.preset_selected, [selected_preset])
	assert_false(menus.visible)
	assert_false(menus.menus.preset_selection.visible)


func test_primary_weapon_selected():
	# given
	var item = ItemGridMenuElement.new(
		StaticPrimaryWeaponHandler.handlers.REVOLVER,
		"res://icon.svg",
		"",
		"",
	)
	watch_signals(menus)
	# when
	menus.open_primary_weapon()
	menus.menus.primary_weapon.item_selected.emit(item)
	# then
	assert_signal_emitted_with_parameters(
		menus.primary_weapon_selected,
		[StaticPrimaryWeaponHandler.handlers.REVOLVER],
	)
	assert_false(menus.visible)
	assert_false(menus.menus.primary_weapon.visible)


func test_elimination_text_updated():
	# given
	watch_signals(menus)
	# when
	menus.open_elimination_text()
	menus.menus.elimination_text.elimination_text_updated.emit("elimination_text")
	# then
	assert_signal_emitted_with_parameters(menus.elimination_text_updated, ["elimination_text"])
	assert_false(menus.visible)
	assert_false(menus.menus.elimination_text.visible)


func test_eyes_selection_updated():
	# given
	watch_signals(menus)
	# when
	menus.open_eyes_selection()
	menus.menus.eyes_selection.sprite_selected.emit("sprite_path")
	# then
	assert_signal_emitted_with_parameters(menus.eyes_selected, ["sprite_path"])
	assert_false(menus.visible)
	assert_false(menus.menus.eyes_selection.visible)


func test_mouth_selection_updated():
	# given
	watch_signals(menus)
	# when
	menus.open_mouth_selection()
	menus.menus.mouth_selection.sprite_selected.emit("mouth_selection")
	# then
	assert_signal_emitted_with_parameters(menus.mouth_selected, ["mouth_selection"])
	assert_false(menus.visible)
	assert_false(menus.menus.mouth_selection.visible)


var close_menu_params := [
	["preset_selection"],
	["primary_weapon"],
	["elimination_text"],
	["eyes_selection"],
	["mouth_selection"],
	["save_preset"],
]


func test_close_menu(params = use_parameters(close_menu_params)):
	# given
	watch_signals(menus)
	var menu: String = params[0]
	# when
	menus.menus[menu].show()
	menus.menus_close_buttons[menu].pressed.emit()
	# then
	assert_false(menus.visible)
	assert_false(menus.menus[menu].visible)
	assert_signal_emitted(menus.menu_closed)


func test_save_preset_ok():
	# given
	watch_signals(menus)
	# when
	menus.menus.save_preset.save_preset_triggered.emit("preset_name", "preset_description")
	# then
	assert_signal_emitted_with_parameters(menus.save_preset, ["preset_name", "preset_description"])
	assert_false(menus.visible)
	assert_false(menus.menus.save_preset.visible)
	assert_signal_emitted(menus.menu_closed)


func test_override_preset_open():
	# given
	watch_signals(menus)
	# when
	menus.open_save_preset()
	menus.menus.save_preset.open_override_popup.emit()
	# then
	assert_true(menus.menus.override_preset.visible)
	assert_false(menus.menus.save_preset.visible)


var close_override_preset_params := [[true], [false]]


func test_close_override_preset(params = use_parameters(close_override_preset_params)):
	# given
	var press_cancel: bool = params[0]
	# when
	menus.menus.override_preset.show()
	if press_cancel:
		menus \
				.menus \
				.override_preset \
				.get_node("VBoxContainer/HBoxContainer/CancelButton") \
				.pressed \
				.emit()
	else:
		menus.menus.override_preset.get_node("OverridePresetCloseButton").pressed.emit()
	# then
	assert_false(menus.menus.override_preset.visible)
