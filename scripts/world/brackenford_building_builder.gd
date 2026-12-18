extends RefCounted
class_name BrackenfordBuildingBuilder

## First architectural assembly pass for the authored Brackenford plots.
## Uses individually profiled masonry/timber masses, real door openings, roof planes,
## deep-set windows, trim and landmark details. Imported hero models can replace each
## building root later without changing its plot, identity, or district anchor.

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
		var building_id := str(plot.get("id", ""))
		var profile: Dictionary = profiles.get(building_id, {})
		var building := _build_one(plot, profile, float(district_heights.get(str(plot.get("district", "")), 0.0)), materials)
		if building != null:
			root.add_child(building)
	root.set_meta("building_count", root.get_child_count())
	root.set_meta("assembly_status", "profiled_architectural_shells_first_pass")
	root.set_meta("final_art_ready", false)
	return root


static func _build_one(plot: Dictionary, profile: Dictionary, base_height: float, materials: Dictionary) -> Node3D:
	var id := str(plot.get("id", "building"))
	var footprint: Array = plot.get("footprint_m", [8.0, 8.0])
	if footprint.size() != 2:
		return null
	var width := maxf(footprint[0], 5.0)
	var depth := maxf(footprint[1], 5.0)
	var floors := maxi(int(plot.get("floors", 1)), 1)
	var ground_h := 3.35
	var upper_h := 2.9
	var wall_height := ground_h + float(floors - 1) * upper_h
	var wall_thickness := 0.34
	var roof_pitch := 0.58
	var roof_span := sqrt(pow(width * 0.5, 2.0) + pow(roof_pitch * width * 0.5, 2.0))
	var roof_y := wall_height + roof_pitch * width * 0.5
	var roof_angle := atan2(roof_pitch * width * 0.5, width * 0.5)
	var identity := str(profile.get("identity", id))
	var is_stone := id in ["red_anvil", "harbor_office", "shrine_of_the_turning_tide", "watch_house"]
	var is_landmark := id in ["market_hall", "lantern_house", "shrine_of_the_turning_tide"]
	var wall_mat: Material = materials.get("stone" if is_stone else "plaster", null)
	var timber_mat: Material = materials.get("timber", null)
	var roof_mat: Material = materials.get("roof", null)
	var dark_mat: Material = materials.get("dark", null)
	var glass_mat: Material = materials.get("glass", null)
	var metal_mat: Material = materials.get("metal", null)

	var root := Node3D.new()
	root.name = id
	root.position = Vector3(float(plot.center[0]), base_height, float(plot.center[1]))
	var facing := _facing_yaw(str(plot.get("entrance_facing", "south")))
	root.rotation.y = deg_to_rad(float(plot.get("rotation_deg", 0.0))) + facing
	root.set_meta("building_identity", identity)
	root.set_meta("plot_width_m", width)
	root.set_meta("plot_depth_m", depth)
	root.set_meta("architectural_status", "procedural_shell_pending_imported_hero_asset")

	_add_box(root, "StoneFoundation", Vector3(width + 0.45, 0.48, depth + 0.45), Vector3(0, 0.24, 0), wall_mat, true)
	_add_box(root, "GroundFloorRearWall", Vector3(width, ground_h, wall_thickness), Vector3(0, ground_h * 0.5 + 0.48, -depth * 0.5), wall_mat, true)
	_add_box(root, "GroundFloorLeftWall", Vector3(wall_thickness, ground_h, depth), Vector3(-width * 0.5, ground_h * 0.5 + 0.48, 0), wall_mat, true)
	_add_box(root, "GroundFloorRightWall", Vector3(wall_thickness, ground_h, depth), Vector3(width * 0.5, ground_h * 0.5 + 0.48, 0), wall_mat, true)
	_add_front_wall_with_door(root, width, depth, ground_h, wall_thickness, wall_mat, dark_mat, true)

	for floor_index in range(1, floors):
		var y := 0.48 + ground_h + float(floor_index - 1) * upper_h
		_add_box(root, "Floor_%d_RearWall" % floor_index, Vector3(width, upper_h, wall_thickness), Vector3(0, y + upper_h * 0.5, -depth * 0.5), wall_mat, true)
		_add_box(root, "Floor_%d_LeftWall" % floor_index, Vector3(wall_thickness, upper_h, depth), Vector3(-width * 0.5, y + upper_h * 0.5, 0), wall_mat, true)
		_add_box(root, "Floor_%d_RightWall" % floor_index, Vector3(wall_thickness, upper_h, depth), Vector3(width * 0.5, y + upper_h * 0.5, 0), wall_mat, true)
		_add_front_wall_with_windows(root, width, depth, upper_h, wall_thickness, y, wall_mat, dark_mat, glass_mat, floor_index)

	_add_front_wall_with_windows(root, width, 0.0, wall_thickness, 0.0, wall_mat, dark_mat, glass_mat, 0)
	_add_roof(root, width, depth, roof_span, roof_y, roof_angle, roof_mat, timber_mat)
	_add_timber_frame(root, width, depth, wall_height, timber_mat, is_stone)
	_add_profile_details(root, id, width, depth, wall_height, roof_y, timber_mat, dark_mat, metal_mat)
	if id == "red_anvil":
		_add_chimney(root, width * 0.34, -depth * 0.22, roof_y + 1.0, wall_mat)
	if id == "lantern_house":
		_add_balcony(root, width, depth, wall_height - 0.45, timber_mat, metal_mat)
	if id == "market_hall":
		_add_market_arcade(root, width, depth, ground_h, timber_mat)
	if id == "shrine_of_the_turning_tide":
		_add_shrine_markers(root, width, depth, wall_mat, metal_mat)
	if id == "east_gate_stables":
		_add_stable_rail(root, width, depth, timber_mat)
	if id == "net_loft":
		_add_net_rack(root, width, depth, wall_height, timber_mat)

	var collision := StaticBody3D.new()
	collision.name = "BuildingCollisionEnvelope"
	var collision_shape := CollisionShape3D.new()
	var envelope := BoxShape3D.new()
	envelope.size = Vector3(width, wall_height + 1.5, depth)
	collision_shape.shape = envelope
	collision_shape.position = Vector3(0, (wall_height + 1.5) * 0.5, 0)
	collision.add_child(collision_shape)
	root.add_child(collision)
	root.set_meta("landmark", is_landmark)
	return root


static func _add_front_wall_with_door(root: Node3D, width: float, depth: float, height: float, thickness: float, material: Material, door_material: Material, collidable: bool) -> void:
	var door_w := minf(1.35, width * 0.22)
	var door_h := 2.25
	var side_w := (width - door_w) * 0.5
	var front_z := depth * 0.5
	_add_box(root, "FrontWallLeft", Vector3(side_w, height, thickness), Vector3(-width * 0.5 + side_w * 0.5, height * 0.5 + 0.48, front_z), material, collidable)
	_add_box(root, "FrontWallRight", Vector3(side_w, height, thickness), Vector3(width * 0.5 - side_w * 0.5, height * 0.5 + 0.48, front_z), material, collidable)
	_add_box(root, "DoorLintel", Vector3(door_w, maxf(height - door_h, 0.3), thickness), Vector3(0, door_h + maxf(height - door_h, 0.3) * 0.5 + 0.48, front_z), material, collidable)
	_add_box(root, "DoorLeaf", Vector3(door_w * 0.88, door_h, 0.12), Vector3(0, door_h * 0.5 + 0.48, front_z + thickness * 0.5 + 0.08), door_material, false)
	_add_box(root, "DoorFrameLeft", Vector3(0.12, door_h + 0.12, 0.18), Vector3(-door_w * 0.5 - 0.04, door_h * 0.5 + 0.48, front_z + thickness * 0.5 + 0.06), door_material, false)
	_add_box(root, "DoorFrameRight", Vector3(0.12, door_h + 0.12, 0.18), Vector3(door_w * 0.5 + 0.04, door_h * 0.5 + 0.48, front_z + thickness * 0.5 + 0.06), door_material, false)


static func _add_front_wall_with_windows(root: Node3D, width: float, depth: float, height: float, thickness: float, floor_base: float, wall: Material, trim: Material, glass: Material, floor_index: int) -> void:
	var window_count := 2 if width < 12.0 else 3
	var window_w := minf(1.35, width / float(window_count + 1) * 0.62)
	var window_h := 1.2
	var window_bottom := 0.85
	var window_top := window_bottom + window_h
	var front_z := depth * 0.5
	var segment := width / float(window_count + 1)
	_add_box(root, "F%d_FrontWallLower" % floor_index, Vector3(width, window_bottom, thickness), Vector3(0, floor_base + window_bottom * 0.5, front_z), wall, true)
	_add_box(root, "F%d_FrontWallUpper" % floor_index, Vector3(width, maxf(height - window_top, 0.25), thickness), Vector3(0, floor_base + window_top + maxf(height - window_top, 0.25) * 0.5, front_z), wall, true)
	for i in range(window_count + 1):
		var left_edge := -width * 0.5 + segment * float(i)
		var right_edge := left_edge + segment
		if i < window_count:
			var x := -width * 0.5 + segment * float(i + 1)
			var side_width := maxf((segment - window_w) * 0.5, 0.12)
			_add_box(root, "F%d_WindowPierL_%d" % [floor_index, i], Vector3(side_width, window_h, thickness), Vector3(x - window_w * 0.5 - side_width * 0.5, floor_base + window_bottom + window_h * 0.5, front_z), wall, true)
			_add_box(root, "F%d_WindowPierR_%d" % [floor_index, i], Vector3(side_width, window_h, thickness), Vector3(x + window_w * 0.5 + side_width * 0.5, floor_base + window_bottom + window_h * 0.5, front_z), wall, true)
			_add_box(root, "F%d_WindowGlass_%d" % [floor_index, i], Vector3(window_w, window_h * 0.82, 0.06), Vector3(x, floor_base + window_bottom + window_h * 0.5, front_z + thickness * 0.5 + 0.03), glass, false)
			_add_box(root, "F%d_WindowSill_%d" % [floor_index, i], Vector3(window_w + 0.24, 0.12, 0.24), Vector3(x, floor_base + window_bottom - 0.06, front_z + thickness * 0.5 + 0.04), trim, false)
			_add_box(root, "F%d_WindowLintel_%d" % [floor_index, i], Vector3(window_w + 0.18, 0.12, 0.2), Vector3(x, floor_base + window_top + 0.06, front_z + thickness * 0.5 + 0.04), trim, false)

