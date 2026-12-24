extends Node2D

# Simple dash as a movement bonus

##### VARIABLES #####
#---- CONSTANTS -----
const DASH_VELOCITY := Vector2(3300, 1900)
const MAX_DASHES := 2

#---- STANDARD -----
#==== PRIVATE ====
var _event_audio = EventAudio # for test purposes
var _dashes_available := MAX_DASHES

#==== ONREADY ====
@onready var paths := $"../Paths"
@onready var dash_particles := $"DashParticles"


##### PROCESSING #####
# Called every frame. 'delta' is the elapsed time since the previous frame. Remove the "_" to use it.
func _physics_process(_delta):
	if paths.player_root.is_on_floor():
		reset_dashes()


##### PROTECTED METHODS #####
func _emit_particles() -> void:
	if dash_particles.emitting:
		dash_particles.restart()
	dash_particles.emitting = true


func _play_sound() -> void:
	_event_audio.play_2d("dash", self)


##### PUBLIC METHODS #####
func reset_dashes() -> void:
	_dashes_available = MAX_DASHES


func activate() -> void:
	if (
		_dashes_available > 0 and paths.player_root.get_direction() != Vector2.ZERO
		and not paths.player_root.is_on_floor()
	):
		paths.player_root.override_velocity(
			paths.player_root.get_direction().normalized() * DASH_VELOCITY
		)
		_dashes_available -= 1
		_emit_particles()
		_play_sound()
