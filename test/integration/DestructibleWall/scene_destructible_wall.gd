extends Node2D

##### ENUMS #####
enum DIRECTION {
	DOWN,
	LEFT,
	RIGHT,
}

##### VARIABLES #####
#---- STANDARD -----
#==== ONREADY ====
@onready var onready_paths := {
	"player": $"Player",
	"particles": {
		"down": $"WallBreakParticles/Down",
		"left": $"WallBreakParticles/Left",
		"right": $"WallBreakParticles/Right",
	},
	"walls": {
		"down": $"DestructibleWalls/Down",
		"left": $"DestructibleWalls/Left",
		"right": $"DestructibleWalls/Right",
	},
}


##### PUBLIC METHODS #####
func get_player() -> Node2D:
	return onready_paths.player


func get_player_config(_id: int) -> PlayerConfig:
	return load("res://test/integration/Common/default_player_config.tres")


func get_particles(direction: DIRECTION) -> Node2D:
	match direction:
		DIRECTION.DOWN:
			return onready_paths.particles.down
		DIRECTION.LEFT:
			return onready_paths.particles.left
		DIRECTION.RIGHT:
			return onready_paths.particles.right
	return null # should not happen


func get_wall(direction: DIRECTION) -> Node2D:
	match direction:
		DIRECTION.DOWN:
			return onready_paths.walls.down
		DIRECTION.LEFT:
			return onready_paths.walls.left
		DIRECTION.RIGHT:
			return onready_paths.walls.right
	return null # should not happen


func is_spawn_animation_playing(direction: DIRECTION) -> bool:
	return get_wall(direction) \
			.onready_paths \
			.visual_effects_manager \
			.onready_paths \
			.spawn_animation \
			._animation_tween \
			.is_running()


func set_wall_life(direction: DIRECTION, life: float) -> void:
	var wall = get_wall(direction)
	wall.onready_paths.health_manager.apply_damage(wall.BASE_HEALTH - life)
