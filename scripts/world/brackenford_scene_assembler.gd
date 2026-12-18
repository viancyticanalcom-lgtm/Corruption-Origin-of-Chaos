extends Node3D
class_name BrackenfordSceneAssembler

## Assembles Brackenford terrain, routes, river, harbor, shoreline and profiled buildings.

@export_file("*.json") var exterior_manifest_path := "res://data/settlements/brackenford_exterior.json"
@export_file("*.json") var site_plan_manifest_path := "res://data/settlements/brackenford_site_plan.json"
@export_file("*.json") var river_alignment_path := "res://data/settlements/brackenford_river_alignment.json"
@export_file("*.json") var facade_manifest_path := "res://data/settlements/brackenford_facades.json"
@export var terrain_material: Material
@export var street_materials: Dictionary = {}
@export var river_water_material: Material
@export var riverbed_material: Material
@export var pier_deck_material: Material
@export var pier_timber_material: Material
@export var quay_wall_material: Material
@export var shoreline_gravel_material: Material
@export var shoreline_mud_material: Material
@export var building_materials: Dictionary = {}\n@export var dressing_materials: Dictionary = {}

func _ready() -> void:
	assemble()

func assemble() -> bool:
	var exterior := _load_manifest(exterior_manifest_path)
	var site_plan := _load_manifest(site_plan_manifest_path)
	var river_alignment := _load_manifest(river_alignment_path)
	var facades := _load_manifest(facade_manifest_path)
	if exterior.is_empty() or site_plan.is_empty() or river_alignment.is_empty() or facades.is_empty():
		push_error("Brackenford assembly stopped because a required manifest could not be loaded.")
		return false
	for child_name in ["GeneratedTerrain", "GeneratedStreets", "GeneratedRiver", "GeneratedHarbor", "GeneratedShoreline", "GeneratedBuildings", "GeneratedDistrictDressing"]:
		var previous := get_node_or_null(child_name)
		if previous != null:
			remove_child(previous)
			previous.queue_free()
	var terrain := BrackenfordTerrainBuilder.build_terrain(exterior, site_plan, terrain_material)
	terrain.name = "GeneratedTerrain"
	add_child(terrain)
	var streets := BrackenfordStreetMeshBuilder.build_streets(exterior, street_materials)
	streets.name = "GeneratedStreets"
	add_child(streets)
	var river := BrackenfordRiverBuilder.build_river(river_alignment, river_water_material, riverbed_material)
	river.name = "GeneratedRiver"
	add_child(river)
	var harbor := BrackenfordHarborBuilder.build_harbor(river_alignment, exterior, pier_deck_material, pier_timber_material)
	harbor.name = "GeneratedHarbor"
	add_child(harbor)
	var shoreline := BrackenfordShorelineBuilder.build_shoreline(river_alignment, quay_wall_material, shoreline_gravel_material, shoreline_mud_material)
	shoreline.name = "GeneratedShoreline"
	add_child(shoreline)
	var buildings := BrackenfordBuildingBuilder.build_buildings(site_plan, exterior, facades, building_materials)
	buildings.name = "GeneratedBuildings"
	add_child(buildings)
	var dressing := BrackenfordDistrictDressingBuilder.build_dressing(exterior, dressing_materials)
	dressing.name = "GeneratedDistrictDressing"
	add_child(dressing)
	set_meta("assembly_status", "terrain_streets_river_harbor_shoreline_building_shells_and_district_dressing")
	set_meta("building_count", buildings.get_child_count())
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
