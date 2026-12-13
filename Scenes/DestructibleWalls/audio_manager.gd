extends Node
# Controls the audio of the breakable wall

##### VARIABLES #####
#---- STANDARD -----
#==== PRIVATE ====
var _event_audio = EventAudio # for test purposes

#==== ONREADY ====
@onready var root := $"../"
@onready var trebble_sound := $"WallHitBreakTrebble"
@onready var hit_sound := $"WallHit"


##### PUBLIC METHODS #####
# Note : EventAudio is not used here because sometimes it does not play the sound.
func play_hit() -> void:
	hit_sound.play()


func play_break() -> void:
	_event_audio.play_2d("wall_break", root)


func play_trebble(damage_ratio: float) -> void:
	var final_stream_play_time = trebble_sound.get_stream().get_length() * (1.0 - damage_ratio)
	var initial_stream_play_time = max(0.0, final_stream_play_time - 1.0)
	trebble_sound.play(initial_stream_play_time)


func stop_trebble() -> void:
	trebble_sound.stop()
