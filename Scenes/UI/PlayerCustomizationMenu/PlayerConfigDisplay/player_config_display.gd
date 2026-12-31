extends VBoxContainer

# handles the sprite section in the player selection menu

##### SIGNALS #####
signal primary_weapon_change_requested
signal name_changed(new_name: String)
signal main_color_changed(color: Color)
signal secondary_color_changed(color: Color)
signal eyes_change_triggered
signal eyes_color_changed(color: Color)
signal mouth_change_triggered
signal mouth_color_changed(color: Color)
signal elimination_text_change_triggered
signal open_presets_triggered
signal save_preset_triggered
signal quit_triggered
signal randomize

##### VARIABLES #####
#---- STANDARD -----
#==== ONREADY ====
@onready var config_panel := $"ConfigPanel"
@onready var open_presets_button := $"TopContainer/PresetSelectionButton"
@onready var save_preset_button := $"TopContainer/SavePresetButton"
@onready var quit_button := $"TopContainer/QuitButton"
@onready var name_edit := $"TopContainer/Name"
@onready var randomize_button := $"TopContainer/RandomizeButton"


##### PUBLIC METHODS #####
func update_player(player_config: PlayerConfig) -> void:
	name_edit.text = player_config.PLAYER_NAME
	config_panel.update_config(player_config)


##### SIGNAL MANAGEMENT #####
func _on_primary_pressed() -> void:
	primary_weapon_change_requested.emit()


func _on_player_elimination_text_change_triggered() -> void:
	elimination_text_change_triggered.emit()


func _on_player_eyes_change_triggered() -> void:
	eyes_change_triggered.emit()


func _on_player_eyes_color_changed(color: Color) -> void:
	eyes_color_changed.emit(color)


func _on_player_main_color_changed(color: Color) -> void:
	main_color_changed.emit(color)


func _on_player_mouth_change_triggered() -> void:
	mouth_change_triggered.emit()


func _on_player_mouth_color_changed(color: Color) -> void:
	mouth_color_changed.emit(color)


func _on_player_randomize() -> void:
	randomize.emit()


func _on_player_secondary_color_changed(color: Color) -> void:
	secondary_color_changed.emit(color)


func _on_name_focus_exited() -> void:
	name_changed.emit(name_edit.text)


func _on_preset_selection_button_pressed() -> void:
	open_presets_triggered.emit()


func _on_save_preset_button_pressed() -> void:
	save_preset_triggered.emit()


func _on_quit_button_pressed() -> void:
	quit_triggered.emit()


func _on_visibility_changed() -> void:
	if visible and is_instance_valid(open_presets_button):
		open_presets_button.grab_focus()
