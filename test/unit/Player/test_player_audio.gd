extends "res://addons/gut/test.gd"

##### VARIABLES #####
#---- VARIABLES -----
var audio


##### SETUP #####
func before_each():
	audio = autofree(load("res://Scenes/Player/player_audio.gd").new())


##### TESTS #####
func test_on_player_damage_received():
	# given
	var event_audio = _mock_event_audio()
	# when
	audio._on_player_damage_received(10.0, 15.0, Vector2.RIGHT)
	# then
	assert_called(event_audio, "play_2d", ["hitsound", audio, ""])


##### UTILS #####
func _mock_event_audio():
	var event_audio_mock = double(load("res://test/utils/event_audio_double.gd")).new()
	stub(event_audio_mock, "play_2d").to_do_nothing()
	audio._event_audio = event_audio_mock
	return event_audio_mock
