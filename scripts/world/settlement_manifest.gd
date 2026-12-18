extends RefCounted
class_name SettlementManifest

static func load_json(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_error("Settlement manifest not found: %s" % path)
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Could not open settlement manifest: %s" % path)
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		push_error("Settlement manifest root must be a JSON object.")
		return {}
	return parsed

static func validate(manifest: Dictionary) -> Array[String]:
	var issues: Array[String] = []
	if String(manifest.get("settlement_id", "")).is_empty():
		issues.append("Settlement is missing settlement_id.")
	var buildings: Variant = manifest.get("buildings", [])
	if not buildings is Array:
		issues.append("buildings must be an array.")
		return issues
	var building_ids: Dictionary = {}
	for building in buildings:
		if not building is Dictionary:
			issues.append("Building entry is not an object.")
			continue
		var building_id := String(building.get("id", ""))
		if building_id.is_empty():
			issues.append("Building is missing id.")
		elif building_ids.has(building_id):
			issues.append("Duplicate building id: %s" % building_id)
		else:
			building_ids[building_id] = true
	var npcs: Variant = manifest.get("npcs", [])
	if not npcs is Array:
		issues.append("npcs must be an array.")
		return issues
	var npc_ids: Dictionary = {}
	for npc in npcs:
		if not npc is Dictionary:
			issues.append("NPC entry is not an object.")
			continue
		var npc_id := String(npc.get("id", ""))
		if npc_id.is_empty():
			issues.append("NPC is missing id.")
		elif npc_ids.has(npc_id):
			issues.append("Duplicate NPC id: %s" % npc_id)
		else:
			npc_ids[npc_id] = true
		if int(npc.get("age", 0)) < 18:
			issues.append("Interactive NPC must be an adult: %s" % npc_id)
		for location_key in ["home", "workplace"]:
			var location_id := String(npc.get(location_key, ""))
			if not building_ids.has(location_id) and not manifest.get("layout", {}).get("districts", []).any(func(district): return String(district.get("id", "")) == location_id):
				issues.append("NPC %s references unknown %s: %s" % [npc_id, location_key, location_id])
	return issues
