extends Node
# Singleton class to setup multiplayer actions for each controlers

##### ENUMS #####
enum Devices {
	CONTROLLER_1,
	CONTROLLER_2,
	CONTROLLER_3,
	CONTROLLER_4,
	KEYBOARD = InputEvent.DEVICE_ID_KEYBOARD,
}

##### VARIABLES #####
#---- CONSTANTS -----
const NOT_JOYSTICK_DEVICE_IDS := [
	InputEvent.DEVICE_ID_KEYBOARD,
	InputEvent.DEVICE_ID_EMULATION,
	InputEvent.DEVICE_ID_MOUSE,
]
const DEVICE_ACTION_FORMAT := "%s_%d"
const ACTIONS_TO_MAP := [
	"up",
	"down",
	"left",
	"right",
	"jump",
	"fire",
	"movement_bonus",
	"shield",
	"powerup",
]


##### PROCESSING #####
# Called when the node enters the scene tree for the first time.
func _init():
	_create_devices_actions()


##### PUBLIC METHODS #####
func to_device_action(action: String, device_id: int) -> String:
	if action in ACTIONS_TO_MAP:
		return DEVICE_ACTION_FORMAT % [action, device_id]
	return action


##### PROTECTED METHODS #####
func _create_devices_actions() -> void:
	for device_id in Devices.values():
		for action in ACTIONS_TO_MAP:
			var currentAction = DEVICE_ACTION_FORMAT % [action, device_id]
			InputMap.add_action(currentAction)
			var actionEvents = InputMap.action_get_events(action)
			for event in actionEvents:
				var currentEvent = event.duplicate(true)
				currentEvent.set_device(device_id)
				if (
					_are_both_non_joysticks(event.device, device_id)
					or _are_both_joysticks(event.device, device_id)
				):
					InputMap.action_add_event(currentAction, currentEvent)


func _are_both_non_joysticks(device1: int, device2: int) -> bool:
	return device1 in NOT_JOYSTICK_DEVICE_IDS and device2 in NOT_JOYSTICK_DEVICE_IDS


func _are_both_joysticks(device1: int, device2: int) -> bool:
	return (device1 not in NOT_JOYSTICK_DEVICE_IDS and device2 not in NOT_JOYSTICK_DEVICE_IDS)


func _debug_print_events() -> void:
	for device_id in Devices.values():
		for action in ACTIONS_TO_MAP:
			GSLogger.debug(
				"actions of %s : %s"
				% [
					DEVICE_ACTION_FORMAT % [action, device_id],
					InputMap.action_get_events(DEVICE_ACTION_FORMAT % [action, device_id]),
				]
			)
