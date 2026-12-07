extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var bumper


##### SETUP #####
func before_each():
	bumper = add_child_autofree(load("res://Scenes/Levels/Props/Bumper/bumper.tscn").instantiate())


##### TESTS #####
func test_player_colliding():
	# given
	var player = double(load("res://Scenes/Player/player.tscn")).instantiate()
	stub(player, "override_velocity").to_do_nothing()
	# when
	bumper.body_entered.emit(player)
	# then
	assert_called(player, "override_velocity", [Vector2.UP * bumper.FORCE])
	assert_true(bumper.shaker.is_playing)
