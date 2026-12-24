extends Node2D
# powerup that redirects a projectile when entering

##### SIGNALS #####
signal destroyed()

##### VARIABLES #####
#---- CONSTANTS -----
const COUNTER_BLOCK_SCENE_PATH = "res://Scenes/Weapons/Powerups/Common/element_counter.tscn"
const COUNTER_POSITION := Vector2(0, -100)

#---- EXPORTS -----
@export var LIVES := -1 # Negative for infinite amount

#---- STANDARD -----
#==== PRIVATE ====
var _active := false
var _event_audio = EventAudio # for test purposes
var _counter = null

#==== ONREADY ====
@onready var particles := $"HitEffect"


##### PROCESSING #####
# Called when the node enters the scene tree for the first time.
func _ready():
	if LIVES > 0:
		_counter = load(COUNTER_BLOCK_SCENE_PATH).instantiate()
		_counter.rotation = PI / 2
		_counter.position = COUNTER_POSITION
		_counter.set_amount(LIVES)
		add_child(_counter)
		_counter.empty.connect(_on_element_counter_empty)


##### SIGNAL MANAGEMENT #####
func _on_element_counter_empty() -> void:
	if particles.emitting:
		await particles.finished
	destroyed.emit()


func _on_area_entered(area: Area2D) -> void:
	if not GroupUtils.is_projectile(area):
		return
	area.change_direction(Vector2.RIGHT.rotated(global_rotation).normalized())
	if _active:
		return
	_event_audio.play_2d("chain", self)
	particles.emitting = true
	if is_instance_valid(_counter):
		_counter.decrease()
	_active = true


func _on_hit_effect_finished() -> void:
	_active = false
