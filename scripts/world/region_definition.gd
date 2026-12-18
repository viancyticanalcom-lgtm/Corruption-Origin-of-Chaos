extends Resource
class_name RegionDefinition

@export var region_id: StringName
@export var display_name: String
@export_multiline var description: String
@export_file("*.tscn") var scene_path: String
@export var neighbouring_regions: Array[StringName] = []
@export var recommended_quality_tier: int = 1
@export var is_initial_region: bool = false
@export var estimated_memory_mb: int = 0

func is_valid_definition() -> bool:
	return region_id != &"" and not scene_path.is_empty()
