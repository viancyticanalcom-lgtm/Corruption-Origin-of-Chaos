extends Node
class_name GameState

signal region_changed(previous_region: StringName, next_region: StringName)
signal story_flag_changed(flag_id: StringName, value: Variant)

var current_region: StringName = &""
var story_flags: Dictionary = {}
var completed_quests: Array[StringName] = []
var world_state: Dictionary = {}

func set_current_region(region_id: StringName) -> void:
	if region_id == current_region:
		return
	var previous := current_region
	current_region = region_id
	region_changed.emit(previous, current_region)

func set_story_flag(flag_id: StringName, value: Variant = true) -> void:
	if story_flags.get(flag_id) == value:
		return
	story_flags[flag_id] = value
	story_flag_changed.emit(flag_id, value)

func has_story_flag(flag_id: StringName) -> bool:
	return bool(story_flags.get(flag_id, false))

func mark_quest_completed(quest_id: StringName) -> void:
	if quest_id == &"" or completed_quests.has(quest_id):
		return
	completed_quests.append(quest_id)

func to_save_data() -> Dictionary:
	return {
		"current_region": String(current_region),
		"story_flags": story_flags.duplicate(true),
		"completed_quests": _string_name_array_to_strings(completed_quests),
		"world_state": world_state.duplicate(true)
	}

func apply_save_data(data: Dictionary) -> void:
	current_region = StringName(data.get("current_region", ""))
	story_flags = data.get("story_flags", {}).duplicate(true)
	completed_quests.clear()
	for quest_id in data.get("completed_quests", []):
		completed_quests.append(StringName(quest_id))
	world_state = data.get("world_state", {}).duplicate(true)

func _string_name_array_to_strings(values: Array[StringName]) -> Array[String]:
	var result: Array[String] = []
	for value in values:
		result.append(String(value))
	return result
