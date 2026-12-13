extends Node2D

# handles the audio for the player

##### VARIABLES #####
#---- STANDARD -----
#==== PRIVATE ====
var _event_audio = EventAudio # for test purposes


##### SIGNAL MANAGEMENT #####
func _on_player_damage_received(
	_old_damage: float,
	_new_damage: float,
	_knockback: Vector2,
) -> void:
	_event_audio.play_2d("hitsound", self)
