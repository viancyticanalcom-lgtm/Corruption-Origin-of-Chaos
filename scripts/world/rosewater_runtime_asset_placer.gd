extends RefCounted
class_name RosewaterRuntimeAssetPlacer

## Loads actual skinned GLB performers and environment assets into the live Brackenford scene.
## Character meshes are never given static collision shapes. GLB animation tracks are played in place.
const MANIFEST := "res://data/settlements/rosewater_runtime_assets.json"
const CACHE_DIRECTORY := "user://imported_models/rosewater"

static func place_assets() -> Node3D:
	var root := Node3D.new()
	root.name = "RosewaterRuntimeAssets"
	root.set_meta("runtime_assets_loaded", 0)
	root.set_meta("runtime_assets_pending", 0)
	root.set_meta("runtime_asset_failures", [])
	if not FileAccess.file_exists(MANIFEST):
		root.set_meta("runtime_manifest_missing", true)
		return root
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if not data is Dictionary:
		root.set_meta("runtime_manifest_invalid", true)
		return root
	DirAccess.make_dir_recursive(CACHE_DIRECTORY)
	for entry_variant in data.get("assets", []):
		if not entry_variant is Dictionary:
			continue
		var entry: Dictionary = entry_variant
		var cache_name := String(entry.get("id", "rosewater_asset")).validate_filename() + ".glb"
		var cache_path := CACHE_DIRECTORY.path_join(cache_name)
		if FileAccess.file_exists(cache_path):
			_add_gltf(root, entry, cache_path)
			continue
		var url := String(entry.get("download_url", ""))
		if url.is_empty():
			_continue_failure(root, String(entry.get("id", "unknown")) + ":missing_download_url")
			continue
		var request := HTTPRequest.new()
		request.name = "Download_" + String(entry.get("id", "Rosewater"))
		request.timeout = 45.0
		request.download_file = cache_path
		root.add_child(request)
		request.request_completed.connect(_on_download_completed.bind(root, entry, cache_path, request))
		root.set_meta("runtime_assets_pending", int(root.get_meta("runtime_assets_pending", 0)) + 1)
		request.call_deferred("request", url)
	return root

static func _on_download_completed(result: int, response_code: int, _headers: PackedStringArray, _body: PackedByteArray, root: Node3D, entry: Dictionary, cache_path: String, request: HTTPRequest) -> void:
	if is_instance_valid(root):
		root.set_meta("runtime_assets_pending", maxi(0, int(root.get_meta("runtime_assets_pending", 1)) - 1))
	if result == HTTPRequest.RESULT_SUCCESS and response_code >= 200 and response_code < 300 and is_instance_valid(root):
		_add_gltf(root, entry, cache_path)
	else:
		if FileAccess.file_exists(cache_path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(cache_path))
		if is_instance_valid(root):
			_continue_failure(root, String(entry.get("id", "unknown")) + ":download_failed_http_" + str(response_code))
	request.queue_free()

static func _add_gltf(root: Node3D, entry: Dictionary, cache_path: String) -> void:
	var document := GLTFDocument.new()
	var state := GLTFState.new()
	var error := document.append_from_file(cache_path, state)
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
