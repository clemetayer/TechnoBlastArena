extends Area2D
# bumper to place on a level that sends the player flying upward

##### VARIABLES #####
#---- EXPORTS -----
@export var FORCE := 1500

#---- STANDARD -----
#==== ONREADY ====
@onready var shaker := $"Sprite2D/ShakerComponent2D"


##### SIGNAL MANAGEMENT #####
func _on_body_entered(body: Node2D) -> void:
	if GroupUtils.is_player(body):
		body.override_velocity(Vector2.UP.rotated(rotation) * FORCE)
		shaker.play_shake()
		EventAudio.play_2d("bumper", self)
