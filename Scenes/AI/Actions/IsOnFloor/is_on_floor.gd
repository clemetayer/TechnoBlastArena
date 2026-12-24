@tool
extends ConditionLeaf
class_name ConditionIsOnFloor
# returns true if the AI is on floor


##### PROCESSING #####
func tick(_actor: Node, blackboard: Blackboard) -> int:
	if not blackboard is CommonBlackboard:
		return FAILURE
	var player = blackboard.get_value(CommonBlackboard.PLAYER_KEY)
	if is_instance_valid(player) and player.is_on_floor():
		return SUCCESS
	return FAILURE
