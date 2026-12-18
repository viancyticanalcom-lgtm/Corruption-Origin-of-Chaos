extends Node
class_name RegionRegistry

signal registry_ready(region_count: int)

var _regions: Dictionary = {}

func register_region(definition: RegionDefinition) -> bool:
	if definition == null or not definition.is_valid_definition():
		push_warning("Rejected an invalid region definition.")
		return false
	if _regions.has(definition.region_id):
		push_warning("Duplicate region id: %s" % definition.region_id)
		return false
	_regions[definition.region_id] = definition
	return true

func get_region(region_id: StringName) -> RegionDefinition:
	return _regions.get(region_id) as RegionDefinition

func get_region_ids() -> Array[StringName]:
	var ids: Array[StringName] = []
	for key in _regions.keys():
		ids.append(StringName(key))
	ids.sort()
	return ids

func validate_neighbours() -> Array[String]:
	var issues: Array[String] = []
	for region_id in _regions:
		var definition := _regions[region_id] as RegionDefinition
		for neighbour_id in definition.neighbouring_regions:
			if not _regions.has(neighbour_id):
				issues.append("%s references missing neighbour %s" % [region_id, neighbour_id])
	return issues

func announce_ready() -> void:
	registry_ready.emit(_regions.size())
