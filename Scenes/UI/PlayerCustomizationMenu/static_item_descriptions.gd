extends RefCounted

class_name StaticItemDescriptions
# utils class, mostly for the UI, to get the items descriptions fairly easily

##### VARIABLES #####
#---- CONSTANTS -----
const PRIMARY_WEAPONS := {
	StaticPrimaryWeaponHandler.handlers.REVOLVER: {
		"name": "Revolver",
		"description": "It's a gun. It's basic. It shoots bullets in a straight line. It's an all rounder.",
	},
	StaticPrimaryWeaponHandler.handlers.SHOTGUN: {
		"name": "Shotgun",
		"description": "Fires a spread of small bullets. Deals a lot of damage at close range.",
	},
}


##### PUBLIC METHODS #####
static func get_primary_weapons_descriptions() -> Array:
	return _get_descriptions_generic(PRIMARY_WEAPONS, StaticPrimaryWeaponHandler)


##### PROTECTED METHODS #####
static func _get_descriptions_generic(data: Dictionary, weapon_class) -> Array:
	var items = []
	for id in weapon_class.handlers.values():
		var item = ItemGridMenuElement.new(
			id,
			weapon_class.get_icon_path(id),
			data[id].name,
			data[id].description,
		)
		items.append(item)
	return items
