extends RefCounted
class_name BrackenfordProductionGate

## Cross-checks the settlement's independent authoring manifests before scene work.
## This is a data consistency gate, not a geometry, import or performance test.

static func validate_all(
	exterior: Dictionary,
	site_plan: Dictionary,
	facades: Dictionary,
	scene_package: Dictionary
) -> PackedStringArray:
	var issues := PackedStringArray()
	_check_settlement_id(exterior, "exterior", issues)
	_check_settlement_id(site_plan, "site plan", issues)
	_check_settlement_id(facades, "facades", issues)
	_check_settlement_id(scene_package, "scene package", issues)

	var district_ids := _unique_ids(exterior.get("districts", []), "id", "exterior districts", issues)
	var node_ids := _unique_ids(exterior.get("street_nodes", []), "id", "street nodes", issues)
	var edge_ids := _unique_ids(exterior.get("street_edges", []), "id", "street edges", issues)
	var plot_ids := _unique_ids(site_plan.get("building_plots", []), "id", "building plots", issues)
	var facade_ids := _unique_ids(facades.get("facade_profiles", []), "building_id", "facade profiles", issues)
	var chunk_ids := _unique_ids(scene_package.get("district_chunks", []), "id", "district chunks", issues)

	_compare_id_sets(plot_ids, facade_ids, "building plot", "facade profile", issues)
	_compare_id_sets(district_ids, chunk_ids, "exterior district", "streaming chunk", issues)

	for edge in exterior.get("street_edges", []):
		if not edge is Dictionary:
			continue
		var edge_id := str(edge.get("id", ""))
		if not node_ids.has(str(edge.get("from", ""))):
			issues.append("Street edge %s has no valid start node." % edge_id)
		if not node_ids.has(str(edge.get("to", ""))):
			issues.append("Street edge %s has no valid end node." % edge_id)
		if float(edge.get("width_m", 0.0)) < 1.8:
			issues.append("Street edge %s is below the 1.8 m pedestrian width." % edge_id)

	for district in scene_package.get("district_chunks", []):
		if not district is Dictionary:
			continue
		var district_id := str(district.get("id", ""))
		var anchor: Variant = district.get("anchor", [])
		if not anchor is Array or anchor.size() != 2:
			issues.append("Streaming district %s needs a two-axis anchor." % district_id)
		if float(district.get("load_radius_m", 0.0)) <= 0.0:
			issues.append("Streaming district %s needs a positive load radius." % district_id)
		for neighbor in district.get("keep_loaded_with", []):
			if not chunk_ids.has(str(neighbor)):
				issues.append("Streaming district %s references unknown neighbor %s." % [district_id, str(neighbor)])

	var rules: Dictionary = scene_package.get("streaming_rules", {})
	if int(rules.get("max_simultaneous_district_chunks", 0)) < 2:
		issues.append("Streaming budget must permit at least two adjacent district chunks.")
	if not bool(rules.get("never_unload_player_chunk", false)):
		issues.append("Streaming must protect the player's current district.")
	if not bool(rules.get("never_unload_active_interaction", false)):
		issues.append("Streaming must protect active interactions.")
	if not bool(rules.get("never_unload_quest_critical_actor", false)):
		issues.append("Streaming must protect quest-critical actors.")

	var terrain: Dictionary = site_plan.get("terrain", {})
	var contours: Variant = terrain.get("elevation_contours", [])
	if not contours is Array or contours.size() < 3:
		issues.append("Site plan needs at least three terrain elevation contours.")

	return issues


static func _check_settlement_id(data: Dictionary, label: String, issues: PackedStringArray) -> void:
	if str(data.get("settlement_id", "")) != "brackenford":
		issues.append("%s has an unexpected settlement_id." % label)


static func _unique_ids(entries: Variant, key: String, label: String, issues: PackedStringArray) -> Dictionary:
	var found: Dictionary = {}
	if not entries is Array:
		issues.append("%s must be an array." % label)
		return found
	for entry in entries:
		if not entry is Dictionary:
			issues.append("%s contains a non-object entry." % label)
			continue
		var item_id := str(entry.get(key, ""))
		if item_id.is_empty():
			issues.append("%s contains an empty %s." % [label, key])
		elif found.has(item_id):
			issues.append("%s contains duplicate id: %s" % [label, item_id])
		else:
			found[item_id] = true
	return found


static func _compare_id_sets(
	left: Dictionary,
	right: Dictionary,
	left_label: String,
	right_label: String,
	issues: PackedStringArray
) -> void:
	for item_id in left.keys():
		if not right.has(item_id):
			issues.append("%s %s has no matching %s." % [left_label, item_id, right_label])
	for item_id in right.keys():
		if not left.has(item_id):
			issues.append("%s %s has no matching %s." % [right_label, item_id, left_label])
