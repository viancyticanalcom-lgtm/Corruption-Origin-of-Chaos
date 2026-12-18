extends Node3D
class_name BrackenfordSceneAssembler

## Composes the current terrain and street foundations from the authored manifests.
## Attach to a Node3D in a future Brackenford scene and assign final materials in the Inspector.

@export_file("*.json") var exterior_manifest_path := "res://data/settlements/brackenford_exterior.json"
@export_file("*.json") var site_plan_manifest_path := "res://data/settlements/brackenford_site_plan.json"
@export var terrain_material: Material
@export var street_materials: Dictionary = {}


func _ready() -> void:
	assemble()


func assemble() -> bool:
	var exterior := _load_manifest(exterior_manifest_path)
	var site_plan := _load_manifest(site_plan_manifest_path)
	if exterior.is_empty() or site_plan.is_empty():
		push_error("Brackenford assembly stopped because a required manifest could not be loaded.")
		return false

	var previous_terrain := get_node_or_null("GeneratedTerrain")
	if previous_terrain != null:
		previous_terrain.queue_free()
	var previous_streets := get_node_or_null("GeneratedStreets")
	if previous_streets != null:
		previous_streets.queue_free()

	var terrain := BrackenfordTerrainBuilder.build_terrain(
		exterior,
		site_plan,
		terrain_material
	)
	terrain.name = "GeneratedTerrain"
	add_child(terrain)

	var streets := BrackenfordStreetMeshBuilder.build_streets(
		exterior,
		street_materials
	)
	streets.name = "GeneratedStreets"
	add_child(streets)

	set_meta("assembly_status", "terrain_and_street_blockout")
	set_meta("final_art_ready", false)
	return true


func _load_manifest(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_error("Brackenford manifest does not exist: %s" % path)
		return {}

	var source := FileAccess.get_file_as_string(path)
	var parsed: Variant = JSON.parse_string(source)
	if not parsed is Dictionary:
		push_error("Brackenford manifest is not a valid JSON object: %s" % path)
		return {}
	return parsed
