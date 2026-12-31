extends "res://addons/gut/test.gd"
##### VARIABLES #####

#---- VARIABLES -----
var panel


##### SETUP #####
func before_each():
	panel = add_child_autofree(
		load("res://Scenes/UI/PlayerCustomizationMenu/PlayerConfigPanel/player_config_panel.tscn").instantiate()
	)


##### TESTS #####
func test_set_player_config():
	# given
	var sprite_mock = double(
		load("res://Scenes/UI/PlayerCustomizationMenu/PlayerSprite/player_sprite.gd")
	).new()
	stub(sprite_mock, "update_sprite").to_do_nothing()
	panel.sprites = sprite_mock
	var player_config = PlayerConfig.new()
	player_config.PRIMARY_WEAPON = StaticPrimaryWeaponHandler.handlers.REVOLVER
	var sprite_config = SpriteCustomizationResource.new()
	sprite_config.BODY_COLOR = Color.AQUAMARINE
	sprite_config.OUTLINE_COLOR = Color.BEIGE
	sprite_config.EYES_COLOR = Color.AQUA
	sprite_config.MOUTH_COLOR = Color.RED
	player_config.SPRITE_CUSTOMIZATION = sprite_config
	# when
	panel.update_config(player_config)
	# then
	assert_eq(panel.main_color.color, Color.AQUAMARINE)
	assert_eq(panel.secondary_color.color, Color.BEIGE)
	assert_eq(panel.eyes_color.color, Color.AQUA)
	assert_eq(panel.mouth_color.color, Color.RED)
	assert_eq(
		panel.primary_weapon.icon.resource_path,
		StaticPrimaryWeaponHandler.get_icon_path(StaticPrimaryWeaponHandler.handlers.REVOLVER),
	)
	assert_called(sprite_mock, "update_sprite", [sprite_config])


func test_send_signal_on_main_color_changed():
	# given
	watch_signals(panel)
	# when
	panel.main_color.color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(panel.main_color_changed, [Color.BLUE])


func test_send_signal_on_secondary_color_changed():
	# given
	watch_signals(panel)
	# when
	panel.secondary_color.color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(panel.secondary_color_changed, [Color.BLUE])


func test_send_signal_on_eyes_change_triggered():
	# given
	watch_signals(panel)
	# when
	panel.eyes_edit.pressed.emit()
	# then
	assert_signal_emitted(panel.eyes_change_triggered)


func test_send_signal_on_eyes_color_changed():
	# given
	watch_signals(panel)
	# when
	panel.eyes_color.color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(panel.eyes_color_changed, [Color.BLUE])


func test_send_signal_on_mouth_change_triggered():
	# given
	watch_signals(panel)
	# when
	panel.mouth_edit.pressed.emit()
	# then
	assert_signal_emitted(panel.mouth_change_triggered)


func test_send_signal_on_mouth_color_changed():
	# given
	watch_signals(panel)
	# when
	panel.mouth_color.color_changed.emit(Color.BLUE)
	# then
	assert_signal_emitted_with_parameters(panel.mouth_color_changed, [Color.BLUE])


func test_send_signal_on_elimination_text_change_triggered():
	# given
	watch_signals(panel)
	# when
	panel.elimination_text_edit.pressed.emit()
	# then
	assert_signal_emitted(panel.elimination_text_change_triggered)
