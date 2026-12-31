extends Control

# Main script for the player selection menu

##### SIGNALS #####
signal game_ready(player_configs: Array, lives: int, time: int)

##### VARIABLES #####
#---- CONSTANTS -----
const MAIN_MENU_PATH := "res://Scenes/UI/MainMenu/main_menu.tscn"

#---- STANDARD -----
#==== PRIVATE ====
var _can_go_back_on_shortcut := true # HACK : allows to stay on the player selection menu a little bit after removing the last player (in case you want to add another one)

#==== ONREADY ====
@onready var player_selection_items := $"MarginContainer/VBoxContainer/PlayerGrid"
@onready var start_button := $"MarginContainer/VBoxContainer/GameConfig/StartButton"
@onready var lives := $"MarginContainer/VBoxContainer/GameConfig/MarginContainer/HBoxContainer/LivesConfig"
@onready var time := $"MarginContainer/VBoxContainer/GameConfig/MarginContainer/HBoxContainer/TimeConfig"


##### PROCESSING #####
func _input(event: InputEvent) -> void:
	if event.is_action_released("add_player"):
		_add_player(event.device)
	if (event.is_action_released("ui_cancel") and _get_players_config().size() <= 0 and visible):
		if _can_go_back_on_shortcut:
			_on_back_button_pressed()
		else:
			_can_go_back_on_shortcut = true


##### PROTECTED METHODS #####
func _device_already_added(device: int) -> bool:
	for player_selection_item in player_selection_items.get_children():
		if player_selection_item.get_device_id() == device:
			return true
	return false


func _add_player(device: int) -> void:
	if _device_already_added(device):
		return
	for player_selection_item in player_selection_items.get_children():
		if player_selection_item.get_config() == null:
			player_selection_item.add_user(device)
			return


func _get_players_config() -> Array:
	var configs := []
	for player_selection_item in player_selection_items.get_children():
		var config = player_selection_item.get_config()
		if config != null:
			configs.append(config)
	return configs


##### SIGNAL MANAGEMENT #####
func _on_start_button_pressed() -> void:
	game_ready.emit(_get_players_config(), lives.get_lives(), time.get_time())


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_PATH)


func _on_player_selection_item_player_toggled() -> void:
	_can_go_back_on_shortcut = _get_players_config().size() > 0
	start_button.disabled = _get_players_config().size() < 2
