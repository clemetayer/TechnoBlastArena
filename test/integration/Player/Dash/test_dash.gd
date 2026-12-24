extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var scene
var _sender = InputSender.new(Input)


##### SETUP #####
func before_each():
	scene = load("res://test/integration/Player/Dash/scene_dash.tscn").instantiate()
	add_child_autofree(scene)
	await wait_process_frames(1)


##### TEARDOWN #####
func after_each():
	_sender.release_all()
	_sender.clear()


##### TESTS #####
func test_dash():
	# given
	scene.set_player_config(load("res://test/integration/Common/default_player_config.tres"))
	var player = load("res://Scenes/Player/player.tscn").instantiate()
	scene.add_player(player)
	await wait_seconds(1.0)
	scene.disable_truce()
	# when / then
	_sender.action_down(TestUtils.to_test_action("jump")).hold_for("3f").wait("10f")
	await _sender.idle
	_sender \
			.action_down(TestUtils.to_test_action("right")) \
			.action_down(TestUtils.to_test_action("up")) \
			.action_down(TestUtils.to_test_action("shield")) \
			.hold_for("3f") \
			.wait("10f")
	await _sender.idle
	assert_gt(player.velocity.x, 0)
	assert_lt(player.velocity.y, 0)
	_sender.release_all()
	await wait_seconds(0.25)
	_sender \
			.action_down(TestUtils.to_test_action("left")) \
			.action_down(TestUtils.to_test_action("up")) \
			.action_down(TestUtils.to_test_action("shield")) \
			.hold_for("3f") \
			.wait("10f")
	await _sender.idle
	assert_lt(player.velocity.x, 0)
	assert_lt(player.velocity.y, 0)
	_sender.release_all()
	# this one should not trigger (waiting for the cooldown)
	await wait_seconds(0.1)
	_sender \
			.action_down(TestUtils.to_test_action("shield")) \
			.action_down(TestUtils.to_test_action("up")) \
			.hold_for("3f") \
			.wait("10f")
	await _sender.idle
	assert_gte(abs(player.velocity.y), 0)
	_sender.release_all()
	# after touching the floor, should activate again
	await wait_seconds(2.0)
	_sender.action_down(TestUtils.to_test_action("jump")).hold_for("3f").wait("10f")
	await _sender.idle
	_sender \
			.action_down(TestUtils.to_test_action("shield")) \
			.action_down(TestUtils.to_test_action("up")) \
			.hold_for("3f") \
			.wait("10f")
	await _sender.idle
	assert_lt(player.velocity.y, 0)
	# cleanup
	player.free()
