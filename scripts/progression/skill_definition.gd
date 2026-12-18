extends Resource
class_name SkillDefinition

enum SkillCategory {
	COMBAT,
	MAGIC,
	CRAFTING,
	SOCIAL,
	EXPLORATION,
	UTILITY
}

@export var skill_id: StringName
@export var display_name: String
@export_multiline var description: String
@export var category: SkillCategory = SkillCategory.UTILITY
@export var is_innate: bool = false
@export var can_be_shared: bool = true
@export var tags: Array[StringName] = []

func is_valid_definition() -> bool:
	return skill_id != &"" and not display_name.strip_edges().is_empty()
