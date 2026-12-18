extends Node3D
class_name RegionStreamer

signal region_load_started(region_id: StringName)
signal region_loaded(region_id: StringName, instance: Node3D)
signal region_unloaded(region_id: StringName)

@export var region_parent: Node3D
@export var registry: RegionRegistry

var _loaded_regions: Dictionary = {}
var _loading_regions: Dictionary = {}

func _process(_delta: float) -> void:
	if _loading_regions.is_empty():
		return
	var pending_ids: Array = _loading_regions.keys()
	for region_id_variant in pending_ids:
		var region_id := StringName(region_id_variant)
		var scene_path: String = _loading_regions[region_id]
		var status := ResourceLoader.load_threaded_get_status(scene_path)
		if status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			continue
		_loading_regions.erase(region_id)
		if status != ResourceLoader.THREAD_LOAD_LOADED:
			push_error("Region failed to load: %s" % scene_path)
			continue
		var packed := ResourceLoader.load_threaded_get(scene_path) as PackedScene
		if packed == null:
			push_error("Loaded region is not a PackedScene: %s" % scene_path)
			continue
		var instance := packed.instantiate() as Node3D
		if instance == null:
			push_error("Region root must inherit Node3D: %s" % scene_path)
			continue
		var target_parent := region_parent if region_parent != null else self
		target_parent.add_child(instance)
		_loaded_regions[region_id] = instance
		region_loaded.emit(region_id, instance)

func load_region(region_id: StringName) -> void:
	if _loaded_regions.has(region_id) or _loading_regions.has(region_id):
		return
	if registry == null:
		push_error("RegionStreamer requires a RegionRegistry.")
		return
	var definition := registry.get_region(region_id)
	if definition == null:
		push_warning("Unknown region: %s" % region_id)
		return
	if definition.scene_path.is_empty() or not ResourceLoader.exists(definition.scene_path):
		push_error("Region scene is not configured or does not exist: %s" % definition.scene_path)
		return

	region_load_started.emit(region_id)
	var request_error := ResourceLoader.load_threaded_request(definition.scene_path, "PackedScene")
	if request_error != OK:
		push_error("Could not request region load: %s" % definition.scene_path)
		return
	_loading_regions[region_id] = definition.scene_path

func unload_region(region_id: StringName) -> void:
	if not _loaded_regions.has(region_id):
		return
	var instance := _loaded_regions[region_id] as Node
	if is_instance_valid(instance):
		instance.queue_free()
	_loaded_regions.erase(region_id)
	region_unloaded.emit(region_id)

func unload_all_regions() -> void:
	var ids: Array = _loaded_regions.keys()
	for region_id in ids:
		unload_region(StringName(region_id))

func is_region_loaded(region_id: StringName) -> bool:
	return _loaded_regions.has(region_id)

func get_loaded_region_ids() -> Array[StringName]:
	var result: Array[StringName] = []
	for region_id in _loaded_regions.keys():
		result.append(StringName(region_id))
	result.sort()
	return result
