extends RefCounted
class_name BrackenfordImportedAssetPlacer

## Places original imported GLB/PackedScene assets only.
## Remote CC0 GLBs are downloaded once into user:// and cached for offline reuse.
## Missing or failed assets are skipped; no primitive/procedural substitutes are created.

const DEFAULT_MANIFEST := "res://data/settlements/brackenford_imported_assets.json"
const CACHE_DIRECTORY := "user://imported_models/brackenford"

static func place_assets(manifest_path: String = DEFAULT_MANIFEST) -> Node3D:
	var root := Node3D.new()
	root.name = "BrackenfordImportedAssets"
	root.set_meta("imported_asset_instances", 0)
	root.set_meta("remote_assets_pending", 0)
	root.set_meta("missing_asset_files", [])
	root.set_meta("asset_download_failures", [])
	root.set_meta("rejected_asset_entries", [])

	if not FileAccess.file_exists(manifest_path):
		push_error("Imported structure manifest is missing: %s" % manifest_path)
		root.set_meta("missing_manifest", manifest_path)
		return root

	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(manifest_path))
	if not parsed is Dictionary:
		push_error("Imported structure manifest is invalid: %s" % manifest_path)
		root.set_meta("invalid_manifest", manifest_path)
		return root

	DirAccess.make_dir_recursive(CACHE_DIRECTORY)
	for asset_variant in parsed.get("assets", []):
		if not asset_variant is Dictionary:
			continue
		var asset: Dictionary = asset_variant
		var local_path := str(asset.get("file", ""))
		if not local_path.is_empty() and ResourceLoader.exists(local_path):
			var resource := ResourceLoader.load(local_path)
			if resource is PackedScene:
				_add_packed_scene(root, asset, resource as PackedScene)
			else:
				_append_meta_string(root, "rejected_asset_entries", local_path)
			continue

		var download_url := str(asset.get("download_url", ""))
		if download_url.is_empty():
			if not local_path.is_empty():
				_append_meta_string(root, "missing_asset_files", local_path)
			continue

		var cache_name := str(asset.get("id", "imported_structure")).validate_filename() + ".glb"
		var cache_path := CACHE_DIRECTORY.path_join(cache_name)
		if FileAccess.file_exists(cache_path):
			_add_cached_gltf(root, asset, cache_path)
			continue

		var request := HTTPRequest.new()
		request.name = "Download_" + str(asset.get("id", "Structure"))
		request.timeout = 35.0
		request.download_file = cache_path
		root.add_child(request)
		request.request_completed.connect(_on_remote_asset_completed.bind(root, asset, cache_path, request))
		root.set_meta("remote_assets_pending", int(root.get_meta("remote_assets_pending", 0)) + 1)
		root.set_meta("asset_loading_status", "downloading_original_models")
		# The placer runs before its root is attached to the active scene.
		# Defer requests until the map adds this node to the SceneTree.
		request.call_deferred("request", download_url)
	return root

static func _on_remote_asset_completed(result: int, response_code: int, _headers: PackedStringArray, _body: PackedByteArray, root: Node3D, asset: Dictionary, cache_path: String, request: HTTPRequest) -> void:
	if is_instance_valid(root):
		root.set_meta("remote_assets_pending", maxi(0, int(root.get_meta("remote_assets_pending", 1)) - 1))
	if result != HTTPRequest.RESULT_SUCCESS or response_code < 200 or response_code >= 300:
		if is_instance_valid(root):
			_append_meta_string(root, "asset_download_failures", "%s: http_%s_result_%s" % [str(asset.get("id", "unknown")), str(response_code), str(result)])
			if int(root.get_meta("remote_assets_pending", 0)) == 0:
				root.set_meta("asset_loading_status", "loaded_or_failed")
		if FileAccess.file_exists(cache_path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(cache_path))
		request.queue_free()
		return
	if is_instance_valid(root):
		_add_cached_gltf(root, asset, cache_path)
		if int(root.get_meta("remote_assets_pending", 0)) == 0:
			root.set_meta("asset_loading_status", "loaded_or_failed")
	request.queue_free()

static func _add_cached_gltf(root: Node3D, asset: Dictionary, cache_path: String) -> void:
	var document := GLTFDocument.new()
	var state := GLTFState.new()
	var parse_error := document.append_from_file(cache_path, state)
	if parse_error != OK:
		_append_meta_string(root, "rejected_asset_entries", "%s: gltf_parse_error_%s" % [str(asset.get("id", "unknown")), str(parse_error)])
		return
	var imported_scene := document.generate_scene(state)
	if imported_scene == null:
		_append_meta_string(root, "rejected_asset_entries", "%s: scene_generation_failed" % str(asset.get("id", "unknown")))
		return
	_add_static_mesh_collisions(imported_scene)
	_add_scene_instances(root, asset, imported_scene)

static func _add_packed_scene(root: Node3D, asset: Dictionary, packed_scene: PackedScene) -> void:
	for placement_variant in asset.get("placements", []):
		if not placement_variant is Dictionary:
			continue
		var instance := packed_scene.instantiate()
		_apply_placement(instance, asset, placement_variant)
		root.add_child(instance)
		_increment_instance_count(root)

static func _add_scene_instances(root: Node3D, asset: Dictionary, imported_scene: Node3D) -> void:
	var placements: Array = asset.get("placements", [])
	if placements.is_empty():
		imported_scene.queue_free()
		return
	for index in range(placements.size()):
		var placement: Variant = placements[index]
		if not placement is Dictionary:
			continue
		var instance: Node3D
		if index == 0:
			instance = imported_scene
		else:
			instance = imported_scene.duplicate() as Node3D
		if instance == null:
			continue
		_apply_placement(instance, asset, placement)
		root.add_child(instance)
		_increment_instance_count(root)

static func _apply_placement(instance: Node3D, asset: Dictionary, placement: Dictionary) -> void:
	instance.name = str(placement.get("id", asset.get("id", "ImportedStructure")))
	var position_data: Array = placement.get("position", [0.0, 0.0, 0.0])
	if position_data.size() == 3:
		instance.position = Vector3(float(position_data[0]), float(position_data[1]), float(position_data[2]))
	instance.rotation.y = deg_to_rad(float(placement.get("rotation_deg", 0.0)))
	instance.scale = Vector3.ONE * float(placement.get("uniform_scale", 1.0))
	instance.set_meta("source_asset_id", str(asset.get("id", "")))
	instance.set_meta("source_license", str(asset.get("license", "unknown")))
	instance.set_meta("source_url", str(asset.get("source", "")))

static func _increment_instance_count(root: Node3D) -> void:
	root.set_meta("imported_asset_instances", int(root.get_meta("imported_asset_instances", 0)) + 1)

static func _append_meta_string(root: Node3D, key: String, value: String) -> void:
	var values: Array = root.get_meta(key, [])
	values.append(value)
	root.set_meta(key, values)


static func _add_static_mesh_collisions(node: Node) -> void:
	for child in node.get_children():
		_add_static_mesh_collisions(child)
		if child is MeshInstance3D and child.mesh != null:
			var mesh_instance := child as MeshInstance3D
			var parent := mesh_instance.get_parent()
			if parent == null:
				continue
			var body := StaticBody3D.new()
			body.name = mesh_instance.name + "_ImportedCollision"
			body.transform = mesh_instance.transform
			var collision := CollisionShape3D.new()
			collision.shape = mesh_instance.mesh.create_trimesh_shape()
			if collision.shape == null:
				continue
			body.add_child(collision)
			parent.add_child(body)
