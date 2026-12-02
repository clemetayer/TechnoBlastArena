extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var action_handler: ActionHandlerInput
var sender = InputSender.new(Input)


##### SETUP #####
func before_each():
	action_handler = ActionHandlerInput.new()
	add_child_autofree(action_handler)


##### TEARDOWN #####
func after_each():
	sender.release_all()
	sender.clear()


##### TESTS #####
var press_actions_params := [
	["jump", ActionHandlerBase.actions.JUMP],
	["left", ActionHandlerBase.actions.LEFT],
	["right", ActionHandlerBase.actions.RIGHT],
	["up", ActionHandlerBase.actions.UP],
	["down", ActionHandlerBase.actions.DOWN],
	["fire", ActionHandlerBase.actions.FIRE],
	["movement_bonus", ActionHandlerBase.actions.MOVEMENT_BONUS],
	["shield", ActionHandlerBase.actions.SHIELD],
	["powerup", ActionHandlerBase.actions.POWERUP],
]


func test_press_actions(params = use_parameters(press_actions_params)):
	# given
	var action = params[0]
	var action_enum = params[1]
	action_handler._device = 0
	# when / then
	sender.action_down(LocalMultiplayerControllers.DEVICE_ACTION_FORMAT % [action, 0]).hold_for(.1)
	await wait_process_frames(1)
	assert_eq(action_handler.get_action_state(action_enum), ActionHandlerBase.states.ACTIVE)
	await sender.idle
	await wait_process_frames(1)
	assert_eq(action_handler.get_action_state(action_enum), ActionHandlerBase.states.INACTIVE)


func test_set_relative_aim_position_mouse():
	# given
	action_handler._device = InputEvent.DEVICE_ID_KEYBOARD
	var expected_position = action_handler.get_global_mouse_position() - action_handler.global_position
	# when
	await wait_process_frames(1)
	# then
	assert_eq(action_handler.relative_aim_position, expected_position)


func test_set_relative_aim_position_joystick():
	# given
	action_handler._device = 0
	var expected_position = Vector2(
		Input.get_joy_axis(0, JOY_AXIS_RIGHT_X),
		Input.get_joy_axis(0, JOY_AXIS_RIGHT_Y),
	)
	# when
	await wait_process_frames(1)
	# then
	assert_eq(action_handler.relative_aim_position, expected_position)


func test_action_press_from_other_controller_does_not_update_current():
	# given
	action_handler._device = 0
	# when / then
	sender.action_down(LocalMultiplayerControllers.DEVICE_ACTION_FORMAT % ["jump", 1]).hold_for(.1)
	await wait_process_frames(1)
	assert_eq(
		action_handler.get_action_state(ActionHandlerBase.actions.JUMP),
		ActionHandlerBase.states.INACTIVE,
	)
