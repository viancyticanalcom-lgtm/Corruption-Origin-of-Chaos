extends RefCounted
class_name BrackenfordDistrictDressingBuilder

## First-pass district dressing. These are authored placement props, not final imported hero assets.
## Clear routes are reserved around the market and quay work areas.

static func build_dressing(exterior: Dictionary, materials: Dictionary = {}) -> Node3D:
	var root := Node3D.new()
	root.name = "BrackenfordDistrictDressing"
	var timber: Material = materials.get("timber", _mat(Color(0.22, 0.13, 0.075)))
	var stone: Material = materials.get("stone", _mat(Color(0.38, 0.36, 0.31)))
	var cloth_a: Material = materials.get("cloth_a", _mat(Color(0.42, 0.19, 0.14)))
	var cloth_b: Material = materials.get("cloth_b", _mat(Color(0.72, 0.62, 0.43)))
	var metal: Material = materials.get("metal", _mat(Color(0.18, 0.2, 0.19)))
	var foliage: Material = materials.get("foliage", _mat(Color(0.16, 0.27, 0.16)))
	var wood_light: Material = materials.get("wood_light", _mat(Color(0.38, 0.25, 0.13)))
	var districts: Dictionary = {}
	for district in exterior.get("districts", []):
		if district is Dictionary:
			districts[str(district.get("id", ""))] = district
	_add_market(root, districts.get("market_ward", {}), timber, stone, cloth_a, cloth_b, metal, wood_light)
	_add_quay(root, districts.get("river_quay", {}), timber, stone, metal, wood_light)
	_add_lantern_row(root, districts.get("lantern_row", {}), timber, metal, stone)
	_add_shrine_court(root, districts.get("shrine_court", {}), stone, foliage, timber)
	root.set_meta("dressing_status", "district_prop_blockout_pending_imported_assets")
	root.set_meta("final_art_ready", false)
	return root


static func _add_market(root: Node3D, district: Dictionary, timber: Material, stone: Material, cloth_a: Material, cloth_b: Material, metal: Material, wood_light: Material) -> void:
	var center: Array = district.get("center", [0, 0])
	var y := float(district.get("elevation_m", 3.0)) + 0.04
	var base := Vector3(float(center[0]), y, float(center[1]))
	# Four stalls sit on the plaza perimeter, leaving a five-metre central crossing open.
	for i in range(4):
		var offset := Vector3(-12.0 + float(i) * 8.0, 0, -9.0)
		_add_market_stall(root, "MarketStall_%02d" % i, base + offset, timber, cloth_a if i % 2 == 0 else cloth_b, wood_light)
	_add_well(root, base + Vector3(0, 0, 2.5), stone, metal)
	_add_notice_board(root, base + Vector3(13, 0, 8), timber, wood_light)
	_add_tree(root, base + Vector3(-14, 0, 10), timber, _mat(Color(0.2, 0.29, 0.17)))
	_add_tree(root, base + Vector3(15, 0, -11), timber, _mat(Color(0.17, 0.25, 0.15)))
	for i in range(3):
		_add_crate(root, "MarketCrate_%02d" % i, base + Vector3(-17 + i * 1.4, 0, -2), wood_light, timber)
	_add_barrel(root, base + Vector3(17, 0, 3), timber, metal)


static func _add_quay(root: Node3D, district: Dictionary, timber: Material, stone: Material, metal: Material, wood_light: Material) -> void:
	var center: Array = district.get("center", [-120, -45])
	var y := float(district.get("elevation_m", 0.0)) + 0.05
	var base := Vector3(float(center[0]), y, float(center[1]))
	# Cargo stacks are kept behind the apron centreline, away from the pier approaches.
	for i in range(4):
		_add_crate(root, "QuayCargo_%02d" % i, base + Vector3(-13 + (i % 2) * 1.3, 0, -5 + floori(float(i) / 2.0) * 1.3), wood_light, timber)
	_add_barrel(root, base + Vector3(-8, 0, -6), timber, metal)
	_add_barrel(root, base + Vector3(-6.8, 0, -6), timber, metal)
	_add_workbench(root, base + Vector3(13, 0, -5), timber, wood_light)
	for i in range(3):
		_add_mooring_post(root, base + Vector3(-18 + i * 17, 0, 7), timber, metal)


static func _add_lantern_row(root: Node3D, district: Dictionary, timber: Material, metal: Material, stone: Material) -> void:
	var center: Array = district.get("center", [-35, -115])
	var base := Vector3(float(center[0]), float(district.get("elevation_m", 2.0)), float(center[1]))
	for i in range(3):
		_add_lantern(root, "LaneLantern_%02d" % i, base + Vector3(-7 + i * 7, 0, -2), timber, metal)
	_add_bench(root, base + Vector3(7, 0, 5), timber, stone)
	_add_barrel(root, base + Vector3(-9, 0, 5), timber, metal)


static func _add_shrine_court(root: Node3D, district: Dictionary, stone: Material, foliage: Material, timber: Material) -> void:
	var center: Array = district.get("center", [95, -5])
	var base := Vector3(float(center[0]), float(district.get("elevation_m", 7.0)), float(center[1]))
	_add_tree(root, base + Vector3(-7, 0, 5), timber, foliage)
	_add_tree(root, base + Vector3(8, 0, 6), timber, foliage)
	_add_bench(root, base + Vector3(0, 0, 9), timber, stone)
	for i in range(3):
		_add_standing_stone(root, base + Vector3(-5 + i * 5, 0, -7), stone)


static func _add_market_stall(root: Node3D, id: String, p: Vector3, timber: Material, canopy: Material, wood_light: Material) -> void:
	var stall := Node3D.new()
	stall.name = id
	stall.position = p
	root.add_child(stall)
	for x in [-1.35, 1.35]:
		for z in [-1.0, 1.0]:
			_box(stall, "Post", Vector3(0.16, 2.65, 0.16), Vector3(x, 1.32, z), timber)
	_box(stall, "Counter", Vector3(3.0, 0.18, 1.15), Vector3(0, 0.95, 0.05), wood_light)
	_box(stall, "CounterFront", Vector3(3.0, 0.75, 0.12), Vector3(0, 0.53, 0.58), timber)
	_box(stall, "Canopy", Vector3(3.25, 0.12, 2.55), Vector3(0, 2.62, 0), canopy)
	for x in [-0.95, -0.3, 0.35, 1.0]:
		_box(stall, "CanopySeam", Vector3(0.035, 0.025, 2.45), Vector3(x, 2.69, 0), timber)
	for x in [-0.9, 0.0, 0.9]:
		_box(stall, "ProduceCrate", Vector3(0.58, 0.38, 0.52), Vector3(x, 1.23, -0.05), wood_light)


static func _add_well(root: Node3D, p: Vector3, stone: Material, metal: Material) -> void:
	_cylinder(root, "MarketWellBase", 1.25, 0.8, p + Vector3(0, 0.4, 0), stone)
	_cylinder(root, "WellWater", 0.94, 0.035, p + Vector3(0, 0.83, 0), metal)
	for x in [-1.0, 1.0]:
		_box(root, "WellUpright", Vector3(0.14, 1.7, 0.14), p + Vector3(x, 1.55, 0), stone)
	_box(root, "WellBeam", Vector3(2.3, 0.16, 0.18), p + Vector3(0, 2.35, 0), stone)


static func _add_notice_board(root: Node3D, p: Vector3, timber: Material, board: Material) -> void:
	_box(root, "NoticeBoardLegs", Vector3(0.12, 1.8, 0.12), p + Vector3(-0.65, 0.9, 0), timber)
	_box(root, "NoticeBoardLegs", Vector3(0.12, 1.8, 0.12), p + Vector3(0.65, 0.9, 0), timber)
	_box(root, "NoticeBoard", Vector3(1.55, 1.15, 0.12), p + Vector3(0, 1.65, 0), board)
	_box(root, "NoticeBoardCap", Vector3(1.8, 0.16, 0.3), p + Vector3(0, 2.3, 0), timber)


static func _add_crate(root: Node3D, id: String, p: Vector3, boards: Material, frame: Material) -> void:
	var crate := Node3D.new()
	crate.name = id
	crate.position = p + Vector3(0, 0.48, 0)
	root.add_child(crate)
	_box(crate, "CrateBody", Vector3(0.95, 0.9, 0.85), Vector3.ZERO, boards)
	for x in [-0.38, 0.38]:
		_box(crate, "VerticalStrap", Vector3(0.09, 0.94, 0.9), Vector3(x, 0, 0), frame)
	for z in [-0.31, 0.0, 0.31]:
		_box(crate, "LidBoard", Vector3(0.98, 0.06, 0.28), Vector3(0, 0.48, z), frame)


static func _add_barrel(root: Node3D, p: Vector3, wood: Material, metal: Material) -> void:
	_cylinder(root, "BarrelBody", 0.48, 0.95, p + Vector3(0, 0.48, 0), wood)
	for y in [0.2, 0.72]:
		_cylinder(root, "BarrelHoop", 0.5, 0.055, p + Vector3(0, y, 0), metal)


static func _add_workbench(root: Node3D, p: Vector3, timber: Material, top: Material) -> void:
	_box(root, "QuayWorkBenchTop", Vector3(2.1, 0.16, 0.9), p + Vector3(0, 0.95, 0), top)
	for x in [-0.85, 0.85]:
		for z in [-0.3, 0.3]:
			_box(root, "BenchLeg", Vector3(0.14, 0.95, 0.14), p + Vector3(x, 0.47, z), timber)


static func _add_mooring_post(root: Node3D, p: Vector3, timber: Material, metal: Material) -> void:
	_cylinder(root, "MooringPost", 0.18, 1.05, p + Vector3(0, 0.52, 0), timber)
	_cylinder(root, "MooringCap", 0.25, 0.13, p + Vector3(0, 1.08, 0), metal)


static func _add_lantern(root: Node3D, id: String, p: Vector3, timber: Material, metal: Material) -> void:
	var lamp := Node3D.new()
	lamp.name = id
	lamp.position = p
	root.add_child(lamp)
	_cylinder(lamp, "Post", 0.1, 3.1, Vector3(0, 1.55, 0), timber)
	_box(lamp, "LanternFrame", Vector3(0.55, 0.65, 0.55), Vector3(0, 3.15, 0), metal)
	_box(lamp, "LanternGlass", Vector3(0.38, 0.48, 0.38), Vector3(0, 3.15, 0), _mat(Color(0.85, 0.58, 0.25, 0.8)))
	_box(lamp, "LanternRoof", Vector3(0.72, 0.12, 0.72), Vector3(0, 3.55, 0), timber)


static func _add_bench(root: Node3D, p: Vector3, timber: Material, stone: Material) -> void:
	_box(root, "BenchSeat", Vector3(2.0, 0.14, 0.55), p + Vector3(0, 0.55, 0), timber)
	_box(root, "BenchBack", Vector3(2.0, 0.72, 0.12), p + Vector3(0, 0.94, -0.2), timber)
	for x in [-0.75, 0.75]:
		_box(root, "BenchSupport", Vector3(0.16, 0.55, 0.62), p + Vector3(x, 0.27, 0), stone)


static func _add_tree(root: Node3D, p: Vector3, bark: Material, leaves: Material) -> void:
	_cylinder(root, "TreeTrunk", 0.28, 3.2, p + Vector3(0, 1.6, 0), bark)
	_sphere(root, "TreeCrown_Lower", Vector3(2.4, 2.1, 2.4), p + Vector3(0, 3.0, 0), leaves)
	_sphere(root, "TreeCrown_Upper", Vector3(1.8, 1.8, 1.8), p + Vector3(0.25, 4.2, -0.1), leaves)


static func _add_standing_stone(root: Node3D, p: Vector3, stone: Material) -> void:
	_box(root, "RitualStandingStone", Vector3(0.65, 1.65, 0.32), p + Vector3(0, 0.82, 0), stone)


static func _box(parent: Node3D, node_name: String, size: Vector3, p: Vector3, material: Material) -> void:
	var instance := MeshInstance3D.new()
	instance.name = node_name
	var mesh := BoxMesh.new()
	mesh.size = size
	instance.mesh = mesh
	instance.position = p
	instance.material_override = material
	parent.add_child(instance)


static func _cylinder(parent: Node3D, node_name: String, radius: float, height: float, p: Vector3, material: Material) -> void:
	var instance := MeshInstance3D.new()
	instance.name = node_name
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius * 0.88
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 12
	instance.mesh = mesh
	instance.position = p
	instance.material_override = material
	parent.add_child(instance)


static func _sphere(parent: Node3D, node_name: String, size: Vector3, p: Vector3, material: Material) -> void:
	var instance := MeshInstance3D.new()
	instance.name = node_name
	var mesh := SphereMesh.new()
	mesh.radius = 0.5
	mesh.height = 1.0
	mesh.radial_segments = 12
	mesh.rings = 8
	instance.mesh = mesh
	instance.scale = size
	instance.position = p
	instance.material_override = material
	parent.add_child(instance)


static func _mat(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.92
	return material
