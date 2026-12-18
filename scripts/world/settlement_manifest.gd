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
	var layout: Variant = manifest.get("layout", {})
	if not layout is Dictionary:
		issues.append("layout must be an object.")
		return issues
	var district_ids: Dictionary = {}
	var districts: Variant = layout.get("districts", [])
	if not districts is Array:
		issues.append("layout.districts must be an array.")
		return issues
	for district in districts:
		if not district is Dictionary:
			issues.append("District entry is not an object.")
			continue
		var district_id := String(district.get("id", ""))
		if district_id.is_empty():
			issues.append("District is missing id.")
		elif district_ids.has(district_id):
			issues.append("Duplicate district id: %s" % district_id)
		else:
			district_ids[district_id] = true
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
		var building_district_id := String(building.get("district", ""))
		if not district_ids.has(building_district_id):
			issues.append("Building %s references unknown district: %s" % [building_id, building_district_id])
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
			if not building_ids.has(location_id) and not district_ids.has(location_id):
				issues.append("NPC %s references unknown %s: %s" % [npc_id, location_key, location_id])
	return issues

static func validate_interiors(interior_manifest: Dictionary, settlement: Dictionary) -> Array[String]:
	var issues: Array[String] = []
	var building_ids: Dictionary = {}
	var buildings: Variant = settlement.get("buildings", [])
	if not buildings is Array:
		issues.append("Settlement buildings must be an array.")
		return issues
	for building in buildings:
		if building is Dictionary:
			building_ids[String(building.get("id", ""))] = true
	var interior_entries: Variant = interior_manifest.get("interiors", [])
	if not interior_entries is Array:
		issues.append("Interior manifest entries must be an array.")
		return issues
	var used_buildings: Dictionary = {}
	for interior in interior_entries:
		if not interior is Dictionary:
			issues.append("Interior entry is not an object.")
			continue
		var building_id := String(interior.get("building_id", ""))
		if not building_ids.has(building_id):
			issues.append("Interior references unknown building: %s" % building_id)
		if used_buildings.has(building_id):
			issues.append("Duplicate interior blueprint for building: %s" % building_id)
		used_buildings[building_id] = true
		var floors: Variant = interior.get("floors", [])
		if not floors is Array:
			issues.append("Floors must be an array for building: %s" % building_id)
			continue
		var room_ids: Dictionary = {}
		for floor_data in floors:
			if not floor_data is Dictionary:
				issues.append("Floor entry is not an object in building: %s" % building_id)
				continue
			var rooms: Variant = floor_data.get("rooms", [])
			if not rooms is Array:
				issues.append("Rooms must be an array in building: %s" % building_id)
				continue
			for room in rooms:
				if not room is Dictionary:
					issues.append("Room entry is not an object in building: %s" % building_id)
					continue
				var room_id := String(room.get("id", ""))
				if room_id.is_empty():
					issues.append("Room is missing id in building: %s" % building_id)
				elif room_ids.has(room_id):
					issues.append("Duplicate room id in building %s: %s" % [building_id, room_id])
				else:
					room_ids[room_id] = true
				var room_size: Variant = room.get("size_m", [])
				if not room_size is Array or room_size.size() != 2:
					issues.append("Room %s must define two size_m values." % room_id)
				elif float(room_size[0]) <= 0.0 or float(room_size[1]) <= 0.0:
					issues.append("Room %s dimensions must be positive." % room_id)
	return issues
