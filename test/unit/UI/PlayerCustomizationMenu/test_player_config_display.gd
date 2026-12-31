extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var display


##### SETUP #####
func before_each():
	display = load(
		"res://Scenes/UI/PlayerCustomizationMenu/PlayerConfigDisplay/player_config_display.tscn"
	).instantiate()
	add_child_autofree(display)


##### TESTS #####
func test_update_player():
	# given
	var config_panel = mock_config_panel()
	stub(config_panel, "update_config").to_do_nothing()
	var player_config = PlayerConfig.new()
	player_config.PLAYER_NAME = "name"
	# when
	display.update_player(player_config)
	# then
	assert_called(config_panel, "update_config", [player_config])
	assert_eq(display.name_edit.text, "name")


func test_transfer_primary_weapon_changed():
	# given
	watch_signals(display)
	# when
	display.config_panel.primary_weapon_changed_triggered.emit()
	# then
	assert_signal_emitted(display.primary_weapon_change_requested)


func test_change_name_sends_signal():
	# given
	watch_signals(display)
	display.name_edit.text = "test"
	# when
	display.name_edit.focus_exited.emit()
	# then
	assert_signal_emitted_with_parameters(display.name_changed, ["test"])


func test_transfer_main_color_changed():
	# given
	watch_signals(display)
	# when
	display.config_panel.main_color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(display.main_color_changed, [Color.BLUE])


func test_transfer_secondary_color_changed():
	# given
	watch_signals(display)
	# when
	display.config_panel.secondary_color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(display.secondary_color_changed, [Color.BLUE])


func test_transfer_eyes_change_triggered():
	# given
	watch_signals(display)
	# when
	display.config_panel.eyes_change_triggered.emit()
	# then
	assert_signal_emitted(display.eyes_change_triggered)


func test_transfer_eyes_color_changed():
	# given
	watch_signals(display)
	# when
	display.config_panel.eyes_color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(display.eyes_color_changed, [Color.BLUE])


func test_transfer_mouth_change_triggered():
	# given
	watch_signals(display)
	# when
	display.config_panel.mouth_change_triggered.emit()
	# then
	assert_signal_emitted(display.mouth_change_triggered)


func test_transfer_mouth_color_changed():
	# given
	watch_signals(display)
	# when
	display.config_panel.mouth_color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(display.mouth_color_changed, [Color.BLUE])


func test_transfer_elimination_text_change_requested():
	# given
	watch_signals(display)
	# when
	display.config_panel.elimination_text_change_triggered.emit()
	# then
	assert_signal_emitted(display.elimination_text_change_triggered)


func test_transfer_randomize():
	# given
	watch_signals(display)
	# when
	display.randomize_button.pressed.emit()
	# then
	assert_signal_emitted(display.randomize)


func test_transfer_open_presets():
	# given
	watch_signals(display)
	# when
	display.open_presets_button.pressed.emit()
	# then
	assert_signal_emitted(display.open_presets_triggered)


func test_transfer_save_preset():
	# given
	watch_signals(display)
	# when
	display.save_preset_button.pressed.emit()
	# then
	assert_signal_emitted(display.save_preset_triggered)


func test_transfer_quit_triggered():
	# given
	watch_signals(display)
	# when
	display.quit_button.pressed.emit()
	# then
	assert_signal_emitted(display.quit_triggered)


func test_visible_grabs_focus():
	# given
	display.hide()
	# when
	display.show()
	# then
	assert_true(display.open_presets_button.has_focus())


##### UTILS #####
func mock_config_panel():
	var config_panel = double(
		load("res://Scenes/UI/PlayerCustomizationMenu/PlayerConfigPanel/player_config_panel.gd")
	).new()
	display.config_panel = config_panel
	return config_panel
