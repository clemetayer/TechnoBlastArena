extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var action: ConditionIsOnFloor


##### SETUP #####
func before_each():
	action = ConditionIsOnFloor.new()
	add_child_autofree(action)


##### TESTS #####
func test_tick_not_common_blackboard():
	# given
	var blackboard = Blackboard.new()
	var actor = Node2D.new()
	# when
	var res = action.tick(actor, blackboard)
	# then
	assert_eq(res, ActionLeaf.FAILURE) # just checks the failure, it should not crash
	# cleanup
	blackboard.free()
	actor.free()


var is_on_floor_params := [[true], [false]]


func test_is_on_floor(params = use_parameters(is_on_floor_params)):
	# given
	var on_floor = params[0]
	var player = double(CharacterBody2D).new()
	stub(player, "is_on_floor").to_return(on_floor)
	var blackboard = CommonBlackboard.new()
	blackboard.set_value(CommonBlackboard.PLAYER_KEY, player)
	# when
	var res = action.tick(null, blackboard)
	# then
	assert_eq(res, ConditionLeaf.SUCCESS if on_floor else ConditionLeaf.FAILURE)
	# cleanup
	blackboard.free()
