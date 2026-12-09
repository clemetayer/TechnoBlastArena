extends ActionHandlerBase

class_name ActionHandlerInput
# Action handler with inputs (key pressed, etc.)

##### VARIABLES #####
#---- STANDARD -----
#==== PRIVATE ====
var _input := Input
var _enable_mouse_input := true # mostly to avoid capturing the mouse for the integration tests
var _player: Node2D
var _autoaim_enabled := true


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
	if Input.is_action_just_pressed(
		LocalMultiplayerControllers.to_device_action("toggle_autoaim", _device)
	):
		_autoaim_enabled = !_autoaim_enabled
	_set_relative_aim_position()
	_debug_show_states()


##### PUBLIC METHODS #####
func set_player(player: Node2D) -> void:
	_player = player


##### PROTECTED METHODS #####
func _generic_get_action_state(input_action: String) -> states:
	var local_action = LocalMultiplayerControllers.to_device_action(input_action, _device)
	if _input.is_action_just_pressed(local_action):
		return states.JUST_ACTIVE
	elif _input.is_action_pressed(local_action):
		return states.ACTIVE
	elif _input.is_action_just_released(local_action):
		return states.JUST_INACTIVE
	return states.INACTIVE


func _debug_show_states() -> void:
	DebugInterface.set_debug_text("jump_%d" % _device, _action_states[actions.JUMP])
	DebugInterface.set_debug_text("left_%d" % _device, _action_states[actions.LEFT])
	DebugInterface.set_debug_text("right_%d" % _device, _action_states[actions.RIGHT])
	DebugInterface.set_debug_text("up_%d" % _device, _action_states[actions.UP])
	DebugInterface.set_debug_text("down_%d" % _device, _action_states[actions.DOWN])
	DebugInterface.set_debug_text("fire_%d" % _device, _action_states[actions.FIRE])
	DebugInterface.set_debug_text(
		"movement_bonus_%d" % _device,
		_action_states[actions.MOVEMENT_BONUS],
	)
	DebugInterface.set_debug_text("shield_%d" % _device, _action_states[actions.SHIELD])
	DebugInterface.set_debug_text("powerup_%d" % _device, _action_states[actions.POWERUP])


func _set_relative_aim_position() -> void:
	if not _enable_mouse_input:
		return
	if _autoaim_enabled:
		var players = get_tree().get_nodes_in_group(GroupUtils.PLAYER_GROUP_NAME)
		for player in players:
			if player != _player:
				relative_aim_position = player.get_global_position() - global_position
				return

	if _device == InputEvent.DEVICE_ID_KEYBOARD:
		relative_aim_position = get_global_mouse_position() - global_position
	else:
		var left_joy_axes = _get_left_joy_axes()
		var right_joy_axes = _get_right_joy_axes()
		DebugInterface.set_debug_text("left_joy_axes_%d" % _device, left_joy_axes)
		DebugInterface.set_debug_text("right_joy_axes_%d" % _device, right_joy_axes)
		DebugInterface.set_debug_text("right_joy_axes_length_%d" % _device, right_joy_axes.length())
		if right_joy_axes.length() >= 0.1:
			relative_aim_position = right_joy_axes
			return
		relative_aim_position = left_joy_axes


func _get_right_joy_axes() -> Vector2:
	return Vector2(
		Input.get_joy_axis(_device, JOY_AXIS_RIGHT_X),
		Input.get_joy_axis(_device, JOY_AXIS_RIGHT_Y),
	)


func _get_left_joy_axes() -> Vector2:
	return Vector2(
		Input.get_joy_axis(_device, JOY_AXIS_LEFT_X),
		Input.get_joy_axis(_device, JOY_AXIS_LEFT_Y),
	)
