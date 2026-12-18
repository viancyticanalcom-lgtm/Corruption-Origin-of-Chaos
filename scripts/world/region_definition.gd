extends Resource
class_name RegionDefinition

enum Biome {
	HEARTLAND,
	FOREST,
	MOUNTAIN,
	COAST,
	ARID,
	VOLCANIC,
	CORRUPTED,
	UNDERGROUND
}

@export var region_id: StringName
@export var display_name: String
@export_multiline var description: String
@export var biome: Biome = Biome.HEARTLAND
@export_file("*.tscn") var scene_path: String
@export var neighbouring_regions: Array[StringName] = []
@export var recommended_quality_tier: int = 1
@export var estimated_memory_mb: int = 0
@export var has_settlement: bool = false
@export var has_dungeon: bool = false
@export var is_initial_region: bool = false

func is_valid_definition() -> bool:
	return region_id != &"" and not scene_path.is_empty()
