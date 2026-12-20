extends RefCounted
class_name RosewaterRuntimeAssetPlacer

## Loads bundled GLB performers and environment assets from the installed game.
## No HTTP requests, remote URLs, or first-run downloads are permitted.
const MANIFEST := "res://data/settlements/rosewater_runtime_assets.json"

static func place_assets() -> Node3D:
	var root := Node3D.new()
	root.name = "RosewaterRuntimeAssets"
	root.set_meta("runtime_assets_loaded", 0)
	root.set_meta("runtime_assets_pending", 0)
	root.set_meta("runtime_asset_failures", [])
	root.set_meta("runtime_loading_policy", "offline_local_res_only")
	if not FileAccess.file_exists(MANIFEST):
		root.set_meta("runtime_manifest_missing", true)
		return root
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if not data is Dictionary:
		root.set_meta("runtime_manifest_invalid", true)
		return root
	for entry_variant in data.get("assets", []):
		if not entry_variant is Dictionary:
			continue
		var entry: Dictionary = entry_variant
		var local_path := String(entry.get("file", ""))
		if local_path.is_empty() or not local_path.begins_with("res://"):
			_continue_failure(root, String(entry.get("id", "unknown")) + ":invalid_local_resource_path")
			continue
		if not FileAccess.file_exists(local_path):
			_continue_failure(root, String(entry.get("id", "unknown")) + ":bundled_file_missing:" + local_path)
			continue
		_add_gltf(root, entry, local_path)
	return root

static func _add_gltf(root: Node3D, entry: Dictionary, local_path: String) -> void:
	var document := GLTFDocument.new()
	var state := GLTFState.new()
	var error := document.append_from_file(local_path, state)
	if error != OK:
		_continue_failure(root, String(entry.get("id", "unknown")) + ":gltf_parse_" + str(error))
		return
	var scene := document.generate_scene(state)
	if scene == null:
		_continue_failure(root, String(entry.get("id", "unknown")) + ":scene_generation_failed")
		return
	var instance_root := Node3D.new()
	instance_root.name = String(entry.get("id", "RosewaterRuntimeAsset"))
	instance_root.add_child(scene)
	var placement: Dictionary = entry.get("placement", {})
	var p: Array = placement.get("position", [0.0, 0.0, 0.0])
	if p.size() == 3:
		instance_root.position = Vector3(float(p[0]), float(p[1]), float(p[2]))
	instance_root.rotation.y = deg_to_rad(float(placement.get("rotation_deg", 0.0)))
	instance_root.scale = Vector3.ONE * float(placement.get("uniform_scale", 1.0))
	instance_root.set_meta("asset_id", String(entry.get("id", "")))
	instance_root.set_meta("asset_kind", String(entry.get("kind", "")))
	instance_root.set_meta("bundled_file", local_path)
	root.add_child(instance_root)
	if String(entry.get("kind", "")) == "performer":
		_play_first_animation(scene)
	root.set_meta("runtime_assets_loaded", int(root.get_meta("runtime_assets_loaded", 0)) + 1)

static func _play_first_animation(node: Node) -> void:
	if node is AnimationPlayer:
		var player := node as AnimationPlayer
		var names := player.get_animation_list()
		if not names.is_empty():
			player.play(names[0])
	for child in node.get_children():
		_play_first_animation(child)

static func _continue_failure(root: Node3D, message: String) -> void:
	var failures: Array = root.get_meta("runtime_asset_failures", [])
	failures.append(message)
	root.set_meta("runtime_asset_failures", failures)
