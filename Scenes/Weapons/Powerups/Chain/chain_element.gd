extends Node2D
# powerup that redirects a projectile when entering

##### SIGNALS #####
signal destroyed()

##### VARIABLES #####
#---- EXPORTS -----
@export var LIVES := -1 # Negative for infinite amount

#---- STANDARD -----
#==== PRIVATE ====
var _active := false
var _event_audio = EventAudio # for test purposes

#==== ONREADY ====
@onready var counter := $"ElementCounter"
@onready var particles := $"HitEffect"


##### PROCESSING #####
# Called when the node enters the scene tree for the first time.
func _ready():
	if LIVES > 0:
		counter.set_amount(LIVES)
		counter.empty.connect(_on_element_counter_empty)
		return
	counter.queue_free()


##### SIGNAL MANAGEMENT #####
func _on_element_counter_empty() -> void:
	if particles.emitting:
		await particles.finished
	destroyed.emit()


func _on_area_entered(area: Area2D) -> void:
	if GroupUtils.is_projectile(area):
		area.change_direction(Vector2.RIGHT.rotated(global_rotation))
		if not _active and is_instance_valid(counter):
			_event_audio.play_2d("chain", self)
			particles.emitting = true
			counter.decrease()
			_active = true


func _on_hit_effect_finished() -> void:
	_active = false
