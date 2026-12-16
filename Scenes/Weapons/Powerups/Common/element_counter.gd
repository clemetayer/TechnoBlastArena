extends VBoxContainer
# shows dots that can be decreased over time (for instance to show the amount of time a powerup can be triggered)

##### SIGNALS #####
signal empty

##### VARIABLES #####
#---- CONSTANTS -----
const CIRCLE_TEXTURE_LOAD := preload("res://Scenes/Weapons/Powerups/Common/circle_texture.tscn")

##### PUBLIC METHODS #####
func set_amount(amount : int) -> void:
	_clear()
	for child_idx in range(amount):
		add_child(CIRCLE_TEXTURE_LOAD.instantiate())

func decrease() -> void:
	if get_child_count() <= 1:
		empty.emit()
		queue_free()
	get_child(0).queue_free()


##### PROTECTED METHODS #####
func _clear() -> void:
	for child in get_children():
		child.queue_free()
