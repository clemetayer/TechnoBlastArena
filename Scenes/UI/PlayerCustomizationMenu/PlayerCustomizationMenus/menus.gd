extends Control

# handles the menus to edit some player elements

##### SIGNALS #####
signal preset_selected(preset: PlayerConfig)
signal primary_weapon_selected(handler: StaticPrimaryWeaponHandler.handlers)
signal elimination_text_updated(elimination_text: String)
signal save_preset(preset_name: String, preset_description: String)
signal eyes_selected(sprite_path: String)
signal mouth_selected(sprite_path: String)
signal menu_closed

##### VARIABLES #####
#---- STANDARD -----
@onready var menus_close_buttons := {
	"preset_selection": $"PresetSelectionFull/PresetSelectionCloseButton",
	"primary_weapon": $"PrimaryWeaponGridFull/PrimaryWeaponCloseButton",
	"elimination_text": $"EliminationTextEditFull/EliminationTextCloseButton",
	"eyes_selection": $"EyesSelectionFull/EyesSelectionCloseButton",
	"mouth_selection": $"MouthSelectionFull/MouthSelectionCloseButton",
	"save_preset": $"SavePresetFull/SavePresetCloseButton",
	"override_preset": $"OverridePresetFull/OverridePresetCloseButton",
}

@onready var menus := {
	"preset_selection": $"PresetSelectionFull",
	"primary_weapon": $"PrimaryWeaponGridFull",
	"elimination_text": $"EliminationTextEditFull",
	"eyes_selection": $"EyesSelectionFull",
	"mouth_selection": $"MouthSelectionFull",
	"save_preset": $"SavePresetFull",
	"override_preset": $"OverridePresetFull",
}


##### PROCESSING #####
# Called when the node enters the scene tree for the first time.
func _ready():
	_set_primary_weapon_data()


##### PUBLIC METHODS #####
func refresh_presets() -> void:
	menus.preset_selection.refresh()


func open_preset_selection() -> void:
	_common_open_menu("preset_selection")


func open_primary_weapon() -> void:
	_common_open_menu("primary_weapon")


func open_elimination_text() -> void:
	_common_open_menu("elimination_text")


func open_eyes_selection() -> void:
	_common_open_menu("eyes_selection")


func open_mouth_selection() -> void:
	_common_open_menu("mouth_selection")


func open_save_preset() -> void:
	_common_open_menu("save_preset")


##### PROTECTED METHODS #####
func _set_primary_weapon_data() -> void:
	var data = StaticItemDescriptions.get_primary_weapons_descriptions()
	menus.primary_weapon.set_items(data)


func _common_open_menu(menu_name: String) -> void:
	show()
	menus[menu_name].show()


func _common_close_menu(menu_name: String) -> void:
	hide()
	menus[menu_name].hide()
	menu_closed.emit()


##### SIGNAL MANAGEMENT #####
func _on_preset_selection_preset_selected(preset: PlayerConfig) -> void:
	preset_selected.emit(preset)
	_common_close_menu("preset_selection")


func _on_preset_selection_close_button_pressed() -> void:
	_common_close_menu("preset_selection")


func _on_primary_weapon_grid_item_selected(item: ItemGridMenuElement) -> void:
	primary_weapon_selected.emit(item.ITEM_ID)
	_common_close_menu("primary_weapon")


func _on_primary_weapon_close_button_pressed() -> void:
	_common_close_menu("primary_weapon")


func _on_elimination_text_edit_elimination_text_updated(new_text: String) -> void:
	elimination_text_updated.emit(new_text)
	_common_close_menu("elimination_text")


func _on_elimination_text_close_button_pressed() -> void:
	_common_close_menu("elimination_text")


func _on_eyes_selection_sprite_selected(sprite_path: String) -> void:
	eyes_selected.emit(sprite_path)
	_common_close_menu("eyes_selection")


func _on_eyes_selection_close_button_pressed() -> void:
	_common_close_menu("eyes_selection")


func _on_mouth_selection_sprite_selected(sprite_path: String) -> void:
	mouth_selected.emit(sprite_path)
	_common_close_menu("mouth_selection")


func _on_mouth_selection_close_button_pressed() -> void:
	_common_close_menu("mouth_selection")


func _on_save_preset_popup_canceled() -> void:
	hide()


func _on_save_preset_popup_save_preset(preset_name: String, preset_description: String) -> void:
	save_preset.emit(preset_name, preset_description)
	_common_close_menu("save_preset")


func _on_save_preset_close_button_pressed() -> void:
	_common_close_menu("save_preset")


func _on_save_preset_open_override_popup() -> void:
	menus.save_preset.hide()
	menus.override_preset.show()


func _on_override_preset_close_button_pressed() -> void:
	menus.override_preset.hide()
	menus.save_preset.show()


func _on_override_preset_ok_button_pressed() -> void:
	menus.override_preset.hide()
	menus.save_preset.save_preset()
