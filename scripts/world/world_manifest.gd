extends RefCounted
class_name WorldManifest

static func load_json(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_error("World manifest not found: %s" % path)
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Could not open world manifest: %s" % path)
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		push_error("World manifest root must be a JSON object.")
		return {}
	return parsed

static func validate(manifest: Dictionary) -> Array[String]:
	var issues: Array[String] = []
	if String(manifest.get("world_id", "")) != "godseden":
		issues.append("Unexpected or missing world_id.")
	var first_region: Variant = manifest.get("first_region", {})
	if not first_region is Dictionary:
		issues.append("first_region must be an object.")
		return issues
	var subregions: Variant = first_region.get("subregions", [])
	if not subregions is Array or subregions.is_empty():
		issues.append("first_region requires at least one subregion.")
		return issues
	var seen: Dictionary = {}
	for entry in subregions:
		if not entry is Dictionary:
			issues.append("Subregion entry is not an object.")
			continue
		var region_id := String(entry.get("id", ""))
		if region_id.is_empty():
			issues.append("Subregion has no id.")
		elif seen.has(region_id):
			issues.append("Duplicate subregion id: %s" % region_id)
		else:
			seen[region_id] = true
		if not entry.has("center") or not entry.has("biome"):
			issues.append("Subregion %s is missing spatial or biome data." % region_id)
	return issues
