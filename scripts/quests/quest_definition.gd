extends Resource
class_name QuestDefinition

enum QuestType {
	STORY,
	SIDE_ADVENTURE,
	CHARACTER,
	EXPLORATION,
	CONTRACT,
	REPEATABLE
}

@export var quest_id: StringName
@export var title: String
@export_multiline var summary: String
@export var quest_type: QuestType = QuestType.SIDE_ADVENTURE
@export var starting_region: StringName
@export var prerequisite_flags: Array[StringName] = []
@export var completion_flag: StringName
@export var can_be_missed: bool = false
@export var is_main_story_required: bool = false

func is_available(story_flags: Dictionary) -> bool:
	for flag_id in prerequisite_flags:
		if not bool(story_flags.get(flag_id, false)):
			return false
	return true
