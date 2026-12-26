# AI Preview for the player selection menu
extends MarginContainer

##### SIGNALS #####
signal close_triggered
signal show_ai_presets_triggered

##### VARIABLES #####
#---- STANDARD -----
#==== ONREADY ====
@onready var player_sprite := $"HBoxContainer/VBoxContainer/HBoxContainer/PlayerSprite"
@onready var close_button := $"HBoxContainer/VBoxContainer/Tools/HBoxContainer/DeleteButton"
@onready var ai_preset_selection_button := $"HBoxContainer/VBoxContainer/Tools/HBoxContainer/AIPresetSelectionButton"
@onready var primary_weapon := $"HBoxContainer/VBoxContainer/HBoxContainer/PrimaryWeapon"
@onready var player_name := $"HBoxContainer/VBoxContainer/Name"


##### PUBLIC METHODS #####
func update_ai(player_config: PlayerConfig) -> void:
	player_sprite.update_sprite(player_config.SPRITE_CUSTOMIZATION)
	primary_weapon.texture = load(
		StaticPrimaryWeaponHandler.get_icon_path(player_config.PRIMARY_WEAPON)
	)
	player_name.text = player_config.PLAYER_NAME


##### SIGNAL MANAGEMENT #####
func _on_delete_button_pressed() -> void:
	close_triggered.emit()


func _on_ai_preset_selection_button_pressed() -> void:
	show_ai_presets_triggered.emit()
