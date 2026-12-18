extends RefCounted
class_name BrackenfordExteriorManifest

## Validates the provisional exterior blockout data before scene generation.
## This checks references and dimensions only; it does not validate 3D geometry.

static func validate(data: Dictionary) -> PackedStringArray:
	var errors := PackedStringArray()
	if str(data.get("settlement_id", "")) != "brackenford":
		errors.append("settlement_id must be brackenford.")

	var districts := {}
	for district in data.get("districts", []):
		var district_id := str(district.get("id", ""))
		if district_id.is_empty() or districts.has(district_id):
			errors.append("District ids must be present and unique: %s" % district_id)
		else:
			districts[district_id] = true

	var nodes := {}
	for node in data.get("street_nodes", []):
		var node_id := str(node.get("id", ""))
		if node_id.is_empty() or nodes.has(node_id):
			errors.append("Street node ids must be present and unique: %s" % node_id)
		else:
			nodes[node_id] = true
		if not districts.has(str(node.get("district", ""))):
			errors.append("Street node references unknown district: %s" % node_id)
		if node.get("position", []).size() != 3:
			errors.append("Street node must have a 3D position: %s" % node_id)

	var edges := {}
	for edge in data.get("street_edges", []):
		var edge_id := str(edge.get("id", ""))
		if edge_id.is_empty() or edges.has(edge_id):
			errors.append("Street edge ids must be present and unique: %s" % edge_id)
		else:
			edges[edge_id] = true
		if not nodes.has(str(edge.get("from", ""))) or not nodes.has(str(edge.get("to", ""))):
			errors.append("Street edge has an unknown endpoint: %s" % edge_id)
		if float(edge.get("width_m", 0.0)) < 1.8:
			errors.append("Street edge is narrower than the pedestrian minimum: %s" % edge_id)
		if float(edge.get("slope_max_percent", 0.0)) > 12.0:
			errors.append("Street edge exceeds the blockout slope ceiling: %s" % edge_id)

	for connection in data.get("vertical_connections", []):
		if not nodes.has(str(connection.get("from", ""))) or not nodes.has(str(connection.get("to", ""))):
			errors.append("Vertical connection has an unknown endpoint: %s" % str(connection.get("id", "")))

	var navigation: Dictionary = data.get("navigation_rules", {})
	if float(navigation.get("minimum_pedestrian_clear_width_m", 0.0)) < 1.8:
		errors.append("Minimum pedestrian clear width must be at least 1.8 m.")
	if not bool(navigation.get("no_blocking_props_in_route", false)):
		errors.append("Routes must reserve clear space for pedestrian navigation.")

	return errors
