extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var chain_element


##### SETUP #####
func before_each():
	chain_element = add_child_autofree(
		load("res://Scenes/Weapons/Powerups/Chain/chain_element.tscn").instantiate()
	)


##### TESTS #####
func test_projectile_entered_not_destroyed():
	# given
	watch_signals(chain_element)
	var event_audio = _mock_event_audio()
	var projectile = mock_projectile()
	chain_element.global_rotation = Vector2.RIGHT.angle_to(Vector2.ONE)
	# when
	chain_element.area_entered.emit(projectile)
	# then
	assert_almost_eq(projectile._direction, Vector2.ONE.normalized(), Vector2.ONE * .001)
	assert_signal_not_emitted(chain_element.destroyed)
	assert_called(event_audio, "play_2d", ["chain", chain_element, ""])
	assert_true(chain_element.particles.emitting)


func test_projectile_entered_destroyed():
	# given
	chain_element.LIVES = 1
	chain_element._ready()
	await wait_process_frames(1)
	watch_signals(chain_element)
	var projectile = mock_projectile()
	var event_audio = _mock_event_audio()
	chain_element.global_rotation = Vector2.RIGHT.angle_to(Vector2(2, 3))
	# when
	chain_element.area_entered.emit(projectile)
	# then
	assert_eq(projectile._direction, Vector2(2, 3).normalized())
	assert_called(event_audio, "play_2d", ["chain", chain_element, ""])
	assert_true(chain_element.particles.emitting)
	assert_signal_not_emitted(chain_element.destroyed)
	await wait_for_signal(chain_element.particles.finished, 1.0)
	assert_signal_emitted(chain_element.destroyed, [0])


##### UTILS #####
func mock_projectile():
	var projectile = add_child_autofree(
		load("res://test/unit/Weapons/Powerups/Common/projectile_mock.tscn").instantiate()
	)
	return projectile


func _mock_event_audio():
	var event_audio_mock = double(load("res://test/utils/event_audio_double.gd")).new()
	stub(event_audio_mock, "play_2d").to_do_nothing()
	chain_element._event_audio = event_audio_mock
	return event_audio_mock
