extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var dash


##### SETUP #####
func before_each():
	dash = autofree(load("res://Scenes/Player/Dash/dash.gd").new())


##### TESTS #####
var activate_params := [
	[1, Vector2.ONE, false],
	[0, Vector2.ONE, false],
	[1, Vector2.ZERO, false],
	[1, Vector2.ONE, true],
]


func test_activate(params = use_parameters(activate_params)):
	# given
	var dashes_available = params[0]
	var player_direction = params[1]
	var on_floor = params[2]
	var paths = load("res://Scenes/Player/paths.gd").new()
	dash.paths = paths
	dash._dashes_available = dashes_available
	var mock_player = double(load("res://Scenes/Player/player.gd"), DOUBLE_STRATEGY.INCLUDE_NATIVE).new()
	stub(mock_player, "is_on_floor").to_return(on_floor)
	stub(mock_player, "override_velocity").to_do_nothing()
	stub(mock_player, "get_direction").to_return(player_direction)
	paths.player_root = mock_player
	var particles = GPUParticles2D.new()
	particles.emitting = false
	dash.dash_particles = particles
	var event_audio_mock = double(load("res://test/utils/event_audio_double.gd")).new()
	stub(event_audio_mock, "play_2d").to_do_nothing()
	dash._event_audio = event_audio_mock
	# when
	dash.activate()
	# then
	if dashes_available > 0 and player_direction != Vector2.ZERO and not on_floor:
		assert_called(
			mock_player,
			"override_velocity",
			[player_direction.normalized() * dash.DASH_VELOCITY],
		)
		assert_eq(dash._dashes_available, dashes_available - 1)
		assert_true(particles.emitting)
		assert_called(event_audio_mock, "play_2d", ["dash", dash, ""])
	else:
		assert_not_called(mock_player, "override_velocity")
		assert_eq(dash._dashes_available, dashes_available)
		assert_false(particles.emitting)
		assert_not_called(event_audio_mock, "play_2d")
	# cleanup
	particles.free()
	paths.free()


var reset_dashes_params := [[0, true], [1, true], [2, true], [0, false]]


func test_reset_dashes(params = use_parameters(reset_dashes_params)):
	# given
	var dashes_available = params[0]
	var on_floor = params[1]
	dash._dashes_available = dashes_available
	var paths = load("res://Scenes/Player/paths.gd").new()
	dash.paths = paths
	var mock_player = double(load("res://Scenes/Player/player.gd"), DOUBLE_STRATEGY.INCLUDE_NATIVE).new()
	stub(mock_player, "is_on_floor").to_return(on_floor)
	paths.player_root = mock_player
	# when
	dash._physics_process(1.0 / 60.0)
	# then
	assert_eq(dash._dashes_available, dash.MAX_DASHES if on_floor else dashes_available)
	# cleanup
	paths.free()
