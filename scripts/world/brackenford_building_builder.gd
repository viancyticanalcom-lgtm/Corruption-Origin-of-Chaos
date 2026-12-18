extends RefCounted
class_name BrackenfordBuildingBuilder

## First architectural assembly pass for Brackenford's authored building plots.
## Each plot gets its own massing, entrance, windows, roof and signature details.
## Imported hero models can later replace individual roots without changing plot data.

static func build_buildings(site_plan: Dictionary, exterior: Dictionary, facades: Dictionary, materials: Dictionary = {}) -> Node3D:
	var root := Node3D.new()
	root.name = "BrackenfordBuildings"
	var profiles: Dictionary = {}
	for profile in facades.get("facade_profiles", []):
		if profile is Dictionary:
			profiles[str(profile.get("building_id", ""))] = profile
	var district_heights: Dictionary = {}
	for district in exterior.get("districts", []):
		if district is Dictionary:
			district_heights[str(district.get("id", ""))] = float(district.get("elevation_m", 0.0))
	for plot in site_plan.get("building_plots", []):
		if not plot is Dictionary:
			continue
		var id := str(plot.get("id", ""))
		var profile: Dictionary = profiles.get(id, {})
		var elevation := float(district_heights.get(str(plot.get("district", "")), 0.0))
		var building := _build_one(plot, profile, elevation, materials)
		if building != null:
			root.add_child(building)
	root.set_meta("building_count", root.get_child_count())
	root.set_meta("assembly_status", "twelve_profiled_architectural_shells")
	root.set_meta("final_art_ready", false)
	return root


static func _build_one(plot: Dictionary, profile: Dictionary, base_y: float, materials: Dictionary) -> Node3D:
	var id := str(plot.get("id", "building"))
	var center: Array = plot.get("center", [0.0, 0.0])
	var footprint: Array = plot.get("footprint_m", [8.0, 8.0])
	if center.size() != 2 or footprint.size() != 2:
		return null
	var width := maxf(float(footprint[0]), 5.0)
	var depth := maxf(float(footprint[1]), 5.0)
	var floors := maxi(int(plot.get("floors", 1)), 1)
	var ground_height := 3.35
	var upper_height := 2.9
	var wall_height := ground_height + float(floors - 1) * upper_height
	var wall_thickness := 0.34
	var roof_pitch := 0.58
	var half_run := width * 0.5
	var half_rise := half_run * roof_pitch
	var roof_length := sqrt(half_run * half_run + half_rise * half_rise)
	var roof_y := wall_height + half_rise
	var roof_angle := atan2(half_rise, half_run)
	var identity := str(profile.get("identity", id))
	var stone_building := id in ["red_anvil", "harbor_office", "shrine_of_the_turning_tide", "watch_house"]
	var wall: Material = materials.get("stone" if stone_building else "plaster", null)
	var timber: Material = materials.get("timber", null)
	var roof: Material = materials.get("roof", null)
	var dark: Material = materials.get("dark", null)
	var glass: Material = materials.get("glass", null)
	var metal: Material = materials.get("metal", null)

	var root := Node3D.new()
	root.name = id
	root.position = Vector3(float(center[0]), base_y, float(center[1]))
	root.rotation.y = deg_to_rad(float(plot.get("rotation_deg", 0.0))) + _facing_yaw(str(plot.get("entrance_facing", "south")))
	root.set_meta("building_identity", identity)
	root.set_meta("plot_width_m", width)
	root.set_meta("plot_depth_m", depth)
	root.set_meta("architectural_status", "procedural_shell_pending_imported_hero_asset")

	_add_box(root, "StoneFoundation", Vector3(width + 0.45, 0.48, depth + 0.45), Vector3(0, 0.24, 0), wall, true)
	_add_box(root, "RearWall_Ground", Vector3(width, ground_height, wall_thickness), Vector3(0, 0.48 + ground_height * 0.5, -depth * 0.5), wall, true)
	_add_box(root, "LeftWall_Ground", Vector3(wall_thickness, ground_height, depth), Vector3(-width * 0.5, 0.48 + ground_height * 0.5, 0), wall, true)
	_add_box(root, "RightWall_Ground", Vector3(wall_thickness, ground_height, depth), Vector3(width * 0.5, 0.48 + ground_height * 0.5, 0), wall, true)
	_add_front_door_wall(root, width, depth, ground_height, wall_thickness, wall, dark)

	for floor_index in range(1, floors):
		var floor_base := 0.48 + ground_height + float(floor_index - 1) * upper_height
		_add_box(root, "RearWall_Floor_%d" % floor_index, Vector3(width, upper_height, wall_thickness), Vector3(0, floor_base + upper_height * 0.5, -depth * 0.5), wall, true)
		_add_box(root, "LeftWall_Floor_%d" % floor_index, Vector3(wall_thickness, upper_height, depth), Vector3(-width * 0.5, floor_base + upper_height * 0.5, 0), wall, true)
		_add_box(root, "RightWall_Floor_%d" % floor_index, Vector3(wall_thickness, upper_height, depth), Vector3(width * 0.5, floor_base + upper_height * 0.5, 0), wall, true)
		_add_front_windows(root, width, depth, upper_height, wall_thickness, floor_base, wall, timber, glass, floor_index)

	_add_gable(root, width, depth, wall_height, roof_y, wall)
	_add_roof(root, width, depth, roof_length, roof_y, roof_angle, roof, timber)
	_add_timber_frame(root, width, depth, wall_height, timber, stone_building)
	_add_profile_details(root, id, width, depth, wall_height, roof_y, wall, timber, dark, metal)
	return root


static func _add_front_door_wall(root: Node3D, width: float, depth: float, height: float, thickness: float, wall: Material, door: Material) -> void:
	var door_width := minf(1.35, width * 0.22)
	var door_height := 2.25
	var side_width := (width - door_width) * 0.5
	var front_z := depth * 0.5
	_add_box(root, "FrontWallLeft_Door", Vector3(side_width, height, thickness), Vector3(-width * 0.5 + side_width * 0.5, height * 0.5 + 0.48, front_z), wall, true)
	_add_box(root, "FrontWallRight_Door", Vector3(side_width, height, thickness), Vector3(width * 0.5 - side_width * 0.5, height * 0.5 + 0.48, front_z), wall, true)
	_add_box(root, "DoorLintel", Vector3(door_width, height - door_height, thickness), Vector3(0, 0.48 + door_height + (height - door_height) * 0.5, front_z), wall, true)
	_add_box(root, "DoorLeaf", Vector3(door_width * 0.88, door_height, 0.12), Vector3(0, 0.48 + door_height * 0.5, front_z + thickness * 0.5 + 0.08), door, false)
	_add_box(root, "DoorFrameLeft", Vector3(0.12, door_height + 0.12, 0.18), Vector3(-door_width * 0.5 - 0.04, 0.48 + door_height * 0.5, front_z + thickness * 0.5 + 0.06), door, false)
	_add_box(root, "DoorFrameRight", Vector3(0.12, door_height + 0.12, 0.18), Vector3(door_width * 0.5 + 0.04, 0.48 + door_height * 0.5, front_z + thickness * 0.5 + 0.06), door, false)


static func _add_front_windows(root: Node3D, width: float, depth: float, height: float, thickness: float, floor_base: float, wall: Material, trim: Material, glass: Material, floor_index: int) -> void:
	var count := 2 if width < 12.0 else 3
	var window_width := minf(1.35, width / float(count + 1) * 0.62)
	var window_height := 1.2
	var sill_height := 0.85
	var segment := width / float(count + 1)
	var front_z := depth * 0.5
	_add_box(root, "FrontWallLower_Floor_%d" % floor_index, Vector3(width, sill_height, thickness), Vector3(0, floor_base + sill_height * 0.5, front_z), wall, true)
	_add_box(root, "FrontWallUpper_Floor_%d" % floor_index, Vector3(width, height - sill_height - window_height, thickness), Vector3(0, floor_base + sill_height + window_height + (height - sill_height - window_height) * 0.5, front_z), wall, true)
	for index in range(count):
		var center_x := -width * 0.5 + segment * float(index + 1)
		var pier_width := (segment - window_width) * 0.5
		var window_y := floor_base + sill_height + window_height * 0.5
		_add_box(root, "WindowPierL_%d_%d" % [floor_index, index], Vector3(pier_width, window_height, thickness), Vector3(center_x - window_width * 0.5 - pier_width * 0.5, window_y, front_z), wall, true)
		_add_box(root, "WindowPierR_%d_%d" % [floor_index, index], Vector3(pier_width, window_height, thickness), Vector3(center_x + window_width * 0.5 + pier_width * 0.5, window_y, front_z), wall, true)
		_add_box(root, "WindowGlass_%d_%d" % [floor_index, index], Vector3(window_width, window_height * 0.82, 0.06), Vector3(center_x, window_y, front_z + thickness * 0.5 + 0.03), glass, false)
		_add_box(root, "WindowSill_%d_%d" % [floor_index, index], Vector3(window_width + 0.24, 0.12, 0.24), Vector3(center_x, window_y - window_height * 0.5 - 0.06, front_z + thickness * 0.5 + 0.04), trim, false)
		_add_box(root, "WindowLintel_%d_%d" % [floor_index, index], Vector3(window_width + 0.18, 0.12, 0.2), Vector3(center_x, window_y + window_height * 0.5 + 0.06, front_z + thickness * 0.5 + 0.04), trim, false)


static func _add_gable(root: Node3D, width: float, depth: float, wall_height: float, ridge_y: float, material: Material) -> void:
	for side in [-1.0, 1.0]:
		var z := side * (depth * 0.5)
		var mesh := ArrayMesh.new()
		var vertices := PackedVector3Array([
			Vector3(-width * 0.5, wall_height, z),
			Vector3(width * 0.5, wall_height, z),
			Vector3(0, ridge_y, z)
		])
		var arrays := []
		arrays.resize(Mesh.ARRAY_MAX)
		arrays[Mesh.ARRAY_VERTEX] = vertices
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		var visual := MeshInstance3D.new()
		visual.name = "GableEnd_%s" % str(side)
		visual.mesh = mesh
		if material != null:
			visual.material_override = material
		root.add_child(visual)


static func _add_roof(root: Node3D, width: float, depth: float, slope_length: float, ridge_y: float, angle: float, roof: Material, timber: Material) -> void:
	for side in [-1.0, 1.0]:
		var panel := BoxMesh.new()
		panel.size = Vector3(slope_length + 0.3, 0.22, depth + 1.1)
		var visual := MeshInstance3D.new()
		visual.name = "RoofPlane_%s" % str(side)
		visual.mesh = panel
		visual.position = Vector3(side * width * 0.25, ridge_y - width * 0.145, 0)
		visual.rotation.z = -side * angle
		if roof != null:
			visual.material_override = roof
		root.add_child(visual)
	_add_box(root, "RidgeBeam", Vector3(0.28, 0.3, depth + 1.35), Vector3(0, ridge_y + 0.04, 0), timber, false)


static func _add_timber_frame(root: Node3D, width: float, depth: float, height: float, timber: Material, stone_building: bool) -> void:
	if stone_building:
		return
	for side in [-1.0, 1.0]:
		_add_box(root, "FrontTimberPost_%s" % str(side), Vector3(0.2, height, 0.2), Vector3(side * (width * 0.5 - 0.18), height * 0.5 + 0.48, depth * 0.5 + 0.12), timber, false)
		_add_box(root, "RearTimberPost_%s" % str(side), Vector3(0.2, height, 0.2), Vector3(side * (width * 0.5 - 0.18), height * 0.5 + 0.48, -depth * 0.5 - 0.12), timber, false)
	_add_box(root, "FrontTimberStringCourse", Vector3(width + 0.2, 0.18, 0.2), Vector3(0, 0.62, depth * 0.5 + 0.12), timber, false)
	for floor_index in range(1, int(ceil((height - 3.0) / 2.9)) + 1):
		var y := 0.48 + 3.35 + float(floor_index - 1) * 2.9
		if y < height:
			_add_box(root, "TimberFloorBand_%d" % floor_index, Vector3(width + 0.2, 0.16, 0.2), Vector3(0, y, depth * 0.5 + 0.12), timber, false)


static func _add_profile_details(root: Node3D, id: String, width: float, depth: float, wall_height: float, roof_y: float, stone: Material, timber: Material, dark: Material, metal: Material) -> void:
	if id in ["tide_and_tallow", "silver_thimble"]:
		_add_box(root, "ShopSignBracket", Vector3(0.12, 1.1, 0.12), Vector3(width * 0.35, wall_height * 0.72, depth * 0.5 + 0.48), metal, false)
		_add_box(root, "ShopSignBoard", Vector3(1.4, 0.55, 0.12), Vector3(width * 0.35, wall_height * 0.72 + 0.6, depth * 0.5 + 0.48), timber, false)
	elif id == "red_anvil":
		_add_box(root, "ForgeLintel", Vector3(2.4, 0.22, 0.22), Vector3(0, 2.55, depth * 0.5 + 0.2), dark, false)
		_add_box(root, "VentRidge", Vector3(1.2, 0.35, depth * 0.45), Vector3(0, roof_y + 0.2, 0), dark, false)
		_add_chimney(root, width * 0.34, -depth * 0.22, roof_y + 1.0, stone)
	elif id == "harbor_office":
		_add_box(root, "TideMarkerPlaque", Vector3(0.7, 1.0, 0.12), Vector3(width * 0.34, 2.1, depth * 0.5 + 0.22), metal, false)
	elif id == "watch_house":
		_add_box(root, "BellBracket", Vector3(0.18, 1.2, 0.18), Vector3(width * 0.3, roof_y + 0.8, depth * 0.5), timber, false)
		_add_box(root, "Bell", Vector3(0.38, 0.38, 0.38), Vector3(width * 0.3, roof_y + 1.4, depth * 0.5), metal, false)
	elif id == "ferryman_cottage":
		_add_chimney(root, -width * 0.28, -depth * 0.2, roof_y + 0.55, dark)
	elif id == "lantern_house":
		_add_balcony(root, width, depth, wall_height - 0.45, timber, metal)
		_add_box(root, "LanternSign", Vector3(0.48, 0.85, 0.48), Vector3(-width * 0.3, wall_height * 0.78, depth * 0.5 + 0.65), metal, false)
	elif id == "market_hall":
		_add_market_arcade(root, width, depth, 3.35, timber)
	elif id == "shrine_of_the_turning_tide":
		for x in [-width * 0.32, width * 0.32]:
			_add_box(root, "StandingStone", Vector3(0.42, 2.2, 0.42), Vector3(x, 1.1, depth * 0.5 + 2.2), stone, false)
		_add_box(root, "CopperRidge", Vector3(0.25, 0.22, depth + 1.1), Vector3(0, roof_y + 0.18, 0), metal, false)
	elif id == "east_gate_stables":
		for x in [-width * 0.35, width * 0.35]:
			_add_box(root, "StableHitchPost", Vector3(0.2, 1.4, 0.2), Vector3(x, 0.7, depth * 0.5 + 1.0), timber, false)
		_add_box(root, "StableHitchRail", Vector3(width * 0.8, 0.14, 0.14), Vector3(0, 1.15, depth * 0.5 + 1.0), timber, false)
	elif id == "net_loft":
		for x in [-width * 0.36, width * 0.36]:
			_add_box(root, "NetRackPost", Vector3(0.16, 3.0, 0.16), Vector3(x, wall_height * 0.7, -depth * 0.5 - 1.0), timber, false)
		_add_box(root, "NetRackBeam", Vector3(width * 0.8, 0.16, 0.16), Vector3(0, wall_height * 0.7 + 1.4, -depth * 0.5 - 1.0), timber, false)


static func _add_chimney(root: Node3D, x: float, z: float, y: float, material: Material) -> void:
	_add_box(root, "ChimneyStack", Vector3(0.95, 3.2, 0.95), Vector3(x, y, z), material, false)
	_add_box(root, "ChimneyCap", Vector3(1.2, 0.22, 1.2), Vector3(x, y + 1.6, z), material, false)


static func _add_balcony(root: Node3D, width: float, depth: float, y: float, timber: Material, metal: Material) -> void:
	_add_box(root, "HarborBalconyDeck", Vector3(width * 0.7, 0.18, 1.4), Vector3(0, y, depth * 0.5 + 0.8), timber, false)
	for x in [-width * 0.32, -width * 0.16, 0.0, width * 0.16, width * 0.32]:
		_add_box(root, "BalconyBaluster", Vector3(0.12, 0.95, 0.12), Vector3(x, y + 0.52, depth * 0.5 + 1.42), metal, false)
	_add_box(root, "BalconyHandrail", Vector3(width * 0.7, 0.12, 0.12), Vector3(0, y + 1.0, depth * 0.5 + 1.42), metal, false)


static func _add_market_arcade(root: Node3D, width: float, depth: float, height: float, timber: Material) -> void:
	for x in [-width * 0.36, -width * 0.12, width * 0.12, width * 0.36]:
		_add_box(root, "ArcadePost", Vector3(0.28, height, 0.28), Vector3(x, height * 0.5 + 0.48, depth * 0.5 + 1.1), timber, false)
	_add_box(root, "ArcadeBeam", Vector3(width * 0.9, 0.3, 0.3), Vector3(0, height + 0.48, depth * 0.5 + 1.1), timber, false)


static func _add_box(parent: Node3D, name: String, size: Vector3, position: Vector3, material: Material, collidable: bool) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var visual := MeshInstance3D.new()
	visual.name = name
	visual.mesh = mesh
	visual.position = position
	if material != null:
		visual.material_override = material
	else:
		visual.set_meta("material_required", true)
	parent.add_child(visual)
	if collidable:
		var body := StaticBody3D.new()
		body.name = name + "Collision"
		body.position = position
		var shape := CollisionShape3D.new()
		var box := BoxShape3D.new()
		box.size = size
		shape.shape = box
		body.add_child(shape)
		parent.add_child(body)


static func _facing_yaw(facing: String) -> float:
	match facing:
		"west": return deg_to_rad(-90.0)
		"north": return deg_to_rad(180.0)
		"east": return deg_to_rad(90.0)
		_: return 0.0
