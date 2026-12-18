extends Resource
class_name CharacterProfile

@export var character_id: StringName
@export var display_name: String
@export var race_id: StringName
@export var is_player_character: bool = false
@export var is_adult: bool = true
@export var body_profile_id: StringName
@export var skeleton_profile_id: StringName
@export var appearance: Dictionary = {}
@export var equipped_items: Dictionary = {}
@export var innate_skills: Array[StringName] = []
@export var acquired_skills: Array[StringName] = []
@export var relationship_data: Dictionary = {}

func to_save_data() -> Dictionary:
	return {
		"character_id": String(character_id),
		"display_name": display_name,
		"race_id": String(race_id),
		"is_player_character": is_player_character,
		"is_adult": is_adult,
		"body_profile_id": String(body_profile_id),
		"skeleton_profile_id": String(skeleton_profile_id),
		"appearance": appearance.duplicate(true),
		"equipped_items": equipped_items.duplicate(true),
		"innate_skills": _names_to_strings(innate_skills),
		"acquired_skills": _names_to_strings(acquired_skills),
		"relationship_data": relationship_data.duplicate(true)
	}

func _names_to_strings(values: Array[StringName]) -> Array[String]:
	var result: Array[String] = []
	for value in values:
		result.append(String(value))
	return result
