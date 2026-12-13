extends MovementBonusBase

# Simple dash as a movement bonus

##### VARIABLES #####
#---- CONSTANTS -----
const DASH_VELOCITY := Vector2(3300, 1900)
const MAX_DASHES := 3

#---- EXPORTS -----
@export var DASHES_AVAILABLE := MAX_DASHES

#---- STANDARD -----
#==== PRIVATE ====
var _init_ui_done := false # just to update the UI once on the first frame
var _event_audio = EventAudio # for test purposes

#==== ONREADY ====
@onready var reload_timer := $"ReloadDashTimer"
@onready var dash_particles := $"DashParticles"


##### PROCESSING #####
# Called every frame. 'delta' is the elapsed time since the previous frame. Remove the "_" to use it.
func _process(_delta):
	if not _init_ui_done:
		emit_signal("value_updated", DASHES_AVAILABLE)
		_init_ui_done = true


##### PROTECTED METHODS #####
func _emit_particles() -> void:
	if dash_particles.emitting:
		dash_particles.restart()
	dash_particles.emitting = true


func _play_sound() -> void:
	_event_audio.play_2d("dash", self)


##### PUBLIC METHODS #####
func activate() -> void:
	if DASHES_AVAILABLE > 0 and active:
		player.override_velocity(player.get_direction().normalized() * DASH_VELOCITY)
		DASHES_AVAILABLE -= 1
		emit_signal("value_updated", DASHES_AVAILABLE)
		_emit_particles()
		_play_sound()
		if reload_timer.is_stopped():
			reload_timer.start()


##### SIGNAL MANAGEMENT #####
func _on_reload_dash_timer_timeout():
	DASHES_AVAILABLE += 1
	emit_signal("value_updated", DASHES_AVAILABLE)
	if DASHES_AVAILABLE < MAX_DASHES:
		reload_timer.start()
