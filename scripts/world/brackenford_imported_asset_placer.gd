extends RefCounted
class_name BrackenfordImportedAssetPlacer

## Instantiates only original imported PackedScene/GLB assets listed in the manifest.
## Missing assets are reported and skipped. No primitive or procedural stand-ins.

const DEFAULT_MANIFEST := "res://data/settlements/brackenford_imported_assets.json"

static func place_assets(manifest_path: String = DEFAULT_MANIFEST) -> Node3D:
	var root := Node3D.new()
	root.name = "BrackenfordImportedAssets"
	var loaded: Dictionary = {}
	var placed := 0
	var missing: Array[String] = []
	var rejected: Array[String] = []
	if not FileAccess.file_exists(manifest_path):
		push_error("Imported structure manifest is missing: %s" % manifest_path)
		root.set_meta("missing_manifest", manifest_path)
		root.set_meta("imported_asset_instances", 0)
		return root
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(manifest_path))
	if not parsed is Dictionary:
		push_error("Imported structure manifest is invalid: %s" % manifest_path)
		root.set_meta("invalid_manifest", manifest_path)
		root.set_meta("imported_asset_instances", 0)
		return root
	for asset in parsed.get("assets", []):
		if not asset is Dictionary:
			continue
		var path := str(asset.get("file", ""))
		if path.is_empty():
			continue
		if not loaded.has(path):
			if not ResourceLoader.exists(path):
				missing.append(path)
				continue
			var resource := ResourceLoader.load(path)
			if not resource is PackedScene:
				rejected.append(path)
				continue
			loaded[path] = resource
		for placement in asset.get("placements", []):
			if not placement is Dictionary:
				continue
			var position_data: Array = placement.get("position", [0.0, 0.0, 0.0])
			if position_data.size() != 3:
				rejected.append("%s:invalid_position" % str(placement.get("id", path)))
				continue
			var instance := (loaded[path] as PackedScene).instantiate()
			instance.name = str(placement.get("id", asset.get("id", "ImportedStructure")))
			instance.position = Vector3(float(position_data[0]), float(position_data[1]), float(position_data[2]))
			instance.rotation.y = deg_to_rad(float(placement.get("rotation_deg", 0.0)))
			var uniform_scale := float(placement.get("uniform_scale", 1.0))
			instance.scale = Vector3.ONE * uniform_scale
			instance.set_meta("source_asset_id", str(asset.get("id", "")))
			instance.set_meta("source_license", str(asset.get("license", "unknown")))
			root.add_child(instance)
			placed += 1
	root.set_meta("imported_asset_instances", placed)
	root.set_meta("missing_asset_files", missing)
	root.set_meta("rejected_asset_entries", rejected)
	root.set_meta("procedural_substitutes_allowed", false)
	return root
