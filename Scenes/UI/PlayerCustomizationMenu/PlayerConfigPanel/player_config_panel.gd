extends MarginContainer

# handles the player sprite

##### SIGNALS #####
signal main_color_changed(color: Color)
signal secondary_color_changed(color: Color)
signal eyes_change_triggered
signal eyes_color_changed(color: Color)
signal mouth_change_triggered
signal mouth_color_changed(color: Color)
signal elimination_text_change_triggered
signal primary_weapon_changed_triggered

##### VARIABLES #####
#---- STANDARD -----
#==== ONREADY ====
@onready var main_color := $"ConfigPanel/LeftPanel/MainColor/MainColorPicker"
@onready var secondary_color := $"ConfigPanel/LeftPanel/SecondaryColor/SecondaryColorPicker"
@onready var eyes_color := $"ConfigPanel/LeftPanel/Eyes/Eyes/EyesColorPickerButton"
@onready var eyes_edit := $"ConfigPanel/LeftPanel/Eyes/Eyes/EyesEditButton"
@onready var mouth_color := $"ConfigPanel/LeftPanel/Mouth/Mouth/MouthColorPickerButton"
@onready var mouth_edit = $"ConfigPanel/LeftPanel/Mouth/Mouth/MouthEditButton"
@onready var elimination_text_edit = $"ConfigPanel/LeftPanel/EliminationText/EliminationtextButton"
@onready var primary_weapon := $"ConfigPanel/RightPanel/Primary"
@onready var sprites := $"ConfigPanel/RightPanel/PlayerSprite"


##### PUBLIC METHODS #####
func update_config(config: PlayerConfig) -> void:
	var sprite_config = config.SPRITE_CUSTOMIZATION
	main_color.color = sprite_config.BODY_COLOR
	secondary_color.color = sprite_config.OUTLINE_COLOR
	eyes_color.color = sprite_config.EYES_COLOR
	mouth_color.color = sprite_config.MOUTH_COLOR
	primary_weapon.icon = load(StaticPrimaryWeaponHandler.get_icon_path(config.PRIMARY_WEAPON))
	sprites.update_sprite(sprite_config)


##### SIGNAL MANAGEMENT #####
func _on_player_config_panel_elimination_text_change_triggered() -> void:
	elimination_text_change_triggered.emit()


func _on_player_config_panel_eyes_change_triggered() -> void:
	eyes_change_triggered.emit()


func _on_player_config_panel_eyes_color_changed(color: Color) -> void:
	eyes_color_changed.emit(color)


func _on_player_config_panel_main_color_changed(color: Color) -> void:
	main_color_changed.emit(color)


func _on_player_config_panel_mouth_change_triggered() -> void:
	mouth_change_triggered.emit()


func _on_player_config_panel_mouth_color_changed(color: Color) -> void:
	mouth_color_changed.emit(color)


func _on_player_config_panel_secondary_color_changed(color: Color) -> void:
	secondary_color_changed.emit(color)


func _on_primary_weapon_pressed() -> void:
	primary_weapon_changed_triggered.emit()
