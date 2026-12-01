extends ActionHandlerBase

class_name ActionHandlerInput
# Action handler with inputs (key pressed, etc.)

##### VARIABLES #####
#---- STANDARD -----
#==== PUBLIC ====
var device = InputEvent.DEVICE_ID_KEYBOARD

#==== PRIVATE ====
var _input := Input
var _enable_mouse_input := true # mostly to avoid capturing the mouse for the integration tests


##### PROCESSING #####
# Called every frame. 'delta' is the elapsed time since the previous frame. Remove the "_" to use it.
func _process(_delta):
	_action_states[actions.JUMP] = _generic_get_action_state("jump")
	_action_states[actions.LEFT] = _generic_get_action_state("left")
	_action_states[actions.RIGHT] = _generic_get_action_state("right")
	_action_states[actions.UP] = _generic_get_action_state("up")
	_action_states[actions.DOWN] = _generic_get_action_state("down")
	_action_states[actions.FIRE] = _generic_get_action_state("fire")
	_action_states[actions.MOVEMENT_BONUS] = _generic_get_action_state("movement_bonus")
	_action_states[actions.SHIELD] = _generic_get_action_state("shield")
	_action_states[actions.POWERUP] = _generic_get_action_state("powerup")
	_set_relative_aim_position()
	_debug_show_states()


##### PROTECTED METHODS #####
func _generic_get_action_state(input_action: String) -> states:
	var local_action = LocalMultiplayerControllers.to_device_action(input_action, device)
	if _input.is_action_just_pressed(local_action):
		return states.JUST_ACTIVE
	elif _input.is_action_pressed(local_action):
		return states.ACTIVE
	elif _input.is_action_just_released(local_action):
		return states.JUST_INACTIVE
	return states.INACTIVE


func _debug_show_states() -> void:
	DebugInterface.set_debug_text("jump_%d" % device, _action_states[actions.JUMP])
	DebugInterface.set_debug_text("left_%d" % device, _action_states[actions.LEFT])
	DebugInterface.set_debug_text("right_%d" % device, _action_states[actions.RIGHT])
	DebugInterface.set_debug_text("up_%d" % device, _action_states[actions.UP])
	DebugInterface.set_debug_text("down_%d" % device, _action_states[actions.DOWN])
	DebugInterface.set_debug_text("fire_%d" % device, _action_states[actions.FIRE])
	DebugInterface.set_debug_text(
		"movement_bonus_%d" % device,
		_action_states[actions.MOVEMENT_BONUS],
	)
	DebugInterface.set_debug_text("shield_%d" % device, _action_states[actions.SHIELD])
	DebugInterface.set_debug_text("powerup_%d" % device, _action_states[actions.POWERUP])


func _set_relative_aim_position() -> void:
	if _enable_mouse_input:
		if device == InputEvent.DEVICE_ID_KEYBOARD:
			relative_aim_position = get_global_mouse_position() - global_position
		else:
			relative_aim_position = Vector2(
				Input.get_joy_axis(device, JOY_AXIS_RIGHT_X),
				Input.get_joy_axis(device, JOY_AXIS_RIGHT_Y),
			)
