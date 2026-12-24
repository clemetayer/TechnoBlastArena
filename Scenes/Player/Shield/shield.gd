extends Node2D

class_name Shield

# script for the process_hit system

##### ENUMS #####
enum HitResult {
	IGNORED,
	SHIELDED,
	PARRIED,
}

#---- CONSTANTS -----
const BASE_SHIELD_HEALTH := 150.0

##### VARIABLES #####
const SHIELD_BROKEN_REGEN_TIME := 10 #s
const SHIELD_PASSIVE_HEALTH_REGEN_PER_TICK := 3.0
const SHIELD_PASSIVE_HURT_PER_TICK := 6.0
const DAMAGE_GRADIENT = preload("res://Scenes/Player/damage_text_gradient.tres")
const PARRY_STOP_TIME := 0.33 #s

#---- STANDARD -----
#==== PRIVATE ====
var _shielding := false
var _parrying := false
var _firing := false
var _health := BASE_SHIELD_HEALTH
var _regen_tween: Tween
var _shield_loop_emitter: EventAudioAPI.AudioEmitter2D = null
var _broken_shield_loop_emitter: EventAudioAPI.AudioEmitter2D = null
var _event_audio = EventAudio # for test purposes
var _movement_locked := false

#==== ONREADY ====
@onready var paths := $"../Paths"
@onready var animation_player := $"ParryAnimations"
@onready var shield_particles := $"ShieldParticles"
@onready var parry_time_window := $"ParryTimeWindow"
@onready var broken_shield_particles := $"BrokenShieldParticles"
@onready var broken_shield_anim_particles := $"BrokenShieldAnimParticles"
@onready var broken_shield_regen_bar := $"BrokenShieldRegenBar"


##### PUBLIC METHODS #####
func toggle_shielding(active: bool) -> void:
	var valid_activated = active and paths.player_root.is_on_floor()
	_handle_normal_shield(valid_activated)
	_handle_broken_shield(valid_activated)
	shield_particles.modulate = DAMAGE_GRADIENT.sample(
		float(BASE_SHIELD_HEALTH - _health) / BASE_SHIELD_HEALTH
	)
	_shielding = valid_activated


func activate_parry() -> void:
	if not _is_broken() and paths.player_root.is_on_floor():
		_parrying = true
		_event_audio.play_2d("shield_init", self)
		parry_time_window.start()


func movement_locked() -> bool:
	return _movement_locked


func process_hit(hit_data: PlayerHitData) -> HitResult:
	if _firing or _is_broken():
		return _hit(hit_data)
	if _parrying:
		return _parry(hit_data)
	if _shielding:
		return _shield(hit_data)
	return _hit(hit_data)


func toggle_firing_disable(firing: bool) -> void:
	_firing = firing


##### PROTECTED METHODS #####
func _handle_normal_shield(active: bool) -> void:
	if not _shield_loop_emitter and _should_show_shield(active):
		_shield_loop_emitter = _event_audio.play_2d("shield_loop", self)
		_movement_locked = true
	elif not _should_show_shield(active) and _shield_loop_emitter:
		_event_audio.stop(_shield_loop_emitter)
		_shield_loop_emitter = null
		_movement_locked = false
	shield_particles.emitting = _should_show_shield(active)


func _handle_broken_shield(active: bool) -> void:
	if _should_show_broken_shield(active):
		_movement_locked = false
	if not _broken_shield_loop_emitter and _should_show_broken_shield(active):
		_broken_shield_loop_emitter = _event_audio.play_2d("shield_broken", self)
	elif not _should_show_broken_shield(active) and _broken_shield_loop_emitter:
		_event_audio.stop(_broken_shield_loop_emitter)
		_broken_shield_loop_emitter = null
	broken_shield_particles.emitting = _should_show_broken_shield(active)


func _should_show_shield(shield_active: bool) -> bool:
	return shield_active and not _is_broken() and not _firing


func _should_show_broken_shield(shield_active: bool) -> bool:
	return shield_active and _is_broken() and not _firing


func _hit(hit_data: PlayerHitData) -> HitResult:
	if hit_data.owner != paths.player_root:
		hit_data.hit_process.call(paths.player_root)
	return HitResult.IGNORED


func _parry(hit_data: PlayerHitData) -> HitResult:
	paths.stop_manager.stop_for_duration(PARRY_STOP_TIME)
	hit_data.parry_process.call(paths.player_root, paths.input_synchronizer.relative_aim_position)
	_event_audio.play_2d("parry", self)
	return HitResult.PARRIED


func _shield(hit_data: PlayerHitData) -> HitResult:
	if hit_data.owner == paths.player_root:
		return HitResult.SHIELDED
	_health = clampf(_health - hit_data.shield_damage, 0.0, BASE_SHIELD_HEALTH)
	_event_audio.play_2d("shield_hit", self)
	hit_data.shield_process.call()
	if _health <= 0:
		_shield_broken()
	return HitResult.SHIELDED


func _is_broken() -> bool:
	return _health <= 0


func _shield_broken() -> void:
	_health = 0
	broken_shield_regen_bar.value = 0
	broken_shield_regen_bar.visible = true
	broken_shield_anim_particles.emitting = true
	_event_audio.play_2d("shield_break", self)
	if _regen_tween:
		_regen_tween.kill()
	_regen_tween = create_tween()
	_regen_tween.tween_property(broken_shield_regen_bar, "value", 100, SHIELD_BROKEN_REGEN_TIME)
	_regen_tween.finished.connect(_on_shield_regenerated)
	_regen_tween.play()


##### SIGNAL MANAGEMENT #####
func _on_shield_regenerated() -> void:
	broken_shield_regen_bar.visible = false
	_event_audio.play_2d("shield_regenerated", self)
	_health = BASE_SHIELD_HEALTH


func _on_parry_time_window_timeout() -> void:
	_parrying = false


func _on_shield_passive_regen_timeout() -> void:
	if not _shielding and not _is_broken():
		_health = clampf(_health + SHIELD_PASSIVE_HEALTH_REGEN_PER_TICK, 0.0, BASE_SHIELD_HEALTH)


func _on_passive_hurt_shield_timeout() -> void:
	if _shielding and not _is_broken():
		_health = clampf(_health - SHIELD_PASSIVE_HURT_PER_TICK, 0.0, BASE_SHIELD_HEALTH)
		if _health <= 0:
			_shield_broken()
