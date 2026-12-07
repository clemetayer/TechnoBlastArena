extends RefCounted
class_name TestUtils
# various utils for tests, static functions


##### PUBLIC METHODS #####
static func to_test_action(action_name: String) -> String:
	return LocalMultiplayerControllers.to_device_action(
		action_name,
		LocalMultiplayerControllers.Devices.KEYBOARD,
	)
