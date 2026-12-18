extends RefCounted
class_name BrackenfordImportedAssetPlacer

## Places only original imported GLB assets. Missing files are skipped, never replaced
## with primitive geometry or procedural stand-ins.

const STALL_PATH := "res://assets/3d/brackenford/medieval_merchant_stall.glb"
const HOUSE_PATH := "res://assets/3d/brackenford/timber_framed_house.glb"

static func place_assets() -> Node3D:
	var root := Node3D.new()
	root.name = "BrackenfordImportedAssets"
	var loaded: Dictionary = {}
	var placed := 0
	var missing: Array[String] = []
	var placements := [
		{"id": "MarketStall_West", "path": STALL_PATH, "position": Vector3(-12.0, 3.0, -9.0), "rotation": 0.0, "scale": 0.85},
		{"id": "MarketStall_Centre", "path": STALL_PATH, "position": Vector3(0.0, 3.0, -9.0), "rotation": 0.0, "scale": 0.85},
		{"id": "MarketStall_East", "path": STALL_PATH, "position": Vector3(12.0, 3.0, -9.0), "rotation": 0.0, "scale": 0.85},
		{"id": "FerrymanCottage_Imported", "path": HOUSE_PATH, "position": Vector3(-83.0, 0.0, -83.0), "rotation": 0.0, "scale": 0.65}
	]
	for entry in placements:
		var path: String = entry["path"]
		if not loaded.has(path):
			if not ResourceLoader.exists(path):
				missing.append(path)
				continue
			var resource := ResourceLoader.load(path)
			if resource is not PackedScene:
				missing.append(path)
				continue
			loaded[path] = resource
		var instance := (loaded[path] as PackedScene).instantiate()
		instance.name = str(entry["id"])
		instance.position = entry["position"]
		instance.rotation.y = deg_to_rad(float(entry["rotation"]))
		instance.scale = Vector3.ONE * float(entry["scale"])
		root.add_child(instance)
		placed += 1
	root.set_meta("imported_asset_instances", placed)
	root.set_meta("missing_asset_files", missing)
	root.set_meta("procedural_substitutes_allowed", false)
	return root
