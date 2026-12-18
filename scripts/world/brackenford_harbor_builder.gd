extends RefCounted
class_name BrackenfordHarborBuilder

## Builds provisional timber piers on the north bank using the river's local tangent.
## Geometry is blockout-grade: authored timber materials and final shore transitions are still required.

static func build_harbor(alignment: Dictionary, exterior: Dictionary, deck_material: Material = null, timber_material: Material = null) -> Node3D:
	var points: Array = alignment.get("centerline_points", [])
	var proposals: Array = alignment.get("pier_placement_proposals", [])
	var pier_specs: Array = exterior.get("harbor", {}).get("piers", [])
	var root := Node3D.new()
	root.name = "BrackenfordHarbor"
	root.set_meta("harbor_status", "pier_geometry_blockout")
	root.set_meta("final_art_ready", false)

	for proposal in proposals:
		if not proposal is Dictionary or proposal.get("bank", "") != "north":
			continue
		var control := _find_point(points, str(proposal.get("near_centerline_point", "")))
		var spec := _find_pier_spec(pier_specs, str(proposal.get("id", "")))
		if control.is_empty() or spec.is_empty():
			push_warning("Harbor pier proposal could not be resolved: %s" % str(proposal.get("id", "")))
			continue
		var pier := _build_pier(control, points, proposal, spec, deck_material, timber_material)
		if pier != null:
			root.add_child(pier)
	_add_pier_fittings(root, str(spec.get("id", "")), width_m, length_m, timber_material, deck_material)
	return root


static func _find_point(points: Array, point_id: String) -> Dictionary:
	for point in points:
		if point is Dictionary and str(point.get("id", "")) == point_id:
			return point
	return {}


static func _find_pier_spec(specs: Array, pier_id: String) -> Dictionary:
	for spec in specs:
		if spec is Dictionary and str(spec.get("id", "")) == pier_id:
			return spec
	return {}


static func _build_pier(point: Dictionary, all_points: Array, proposal: Dictionary, spec: Dictionary, deck_material: Material, timber_material: Material) -> Node3D:
	var index := all_points.find(point)
	if index < 0:
		return null
	var before: Dictionary = all_points[maxi(index - 1, 0)]
	var after: Dictionary = all_points[mini(index + 1, all_points.size() - 1)]
	var centerline: Vector2 = Vector2(point.position[0], point.position[1])
	var tangent := (Vector2(after.position[0], after.position[1]) - Vector2(before.position[0], before.position[1])).normalized()
	if tangent.length_squared() < 0.0001:
		return null
	var north_normal := Vector2(-tangent.y, tangent.x)
	if north_normal.y < 0.0:
		north_normal = -north_normal

	var length_m := float(spec.get("length_m", 12.0))
	var width_m := float(spec.get("width_m", 4.0))
	var bank_gap := 1.0
	var shore_distance := float(point.width_m) * 0.5 + bank_gap
	var shore_center := centerline + north_normal * shore_distance
	var pier_center := shore_center - north_normal * (length_m * 0.5)
	var basis := Basis(
		Vector3(tangent.x, 0.0, tangent.y),
		Vector3.UP,
		Vector3(north_normal.x, 0.0, north_normal.y)
	)

	var root := StaticBody3D.new()
	root.name = str(spec.get("id", "Pier"))
	root.transform = Transform3D(basis, Vector3(pier_center.x, 0.28, pier_center.y))
	root.set_meta("placement_status", str(proposal.get("status", "provisional")))
	root.set_meta("pier_length_m", length_m)
	root.set_meta("pier_width_m", width_m)

	var deck := BoxMesh.new()
	deck.size = Vector3(width_m, 0.42, length_m)
	var deck_node := MeshInstance3D.new()
	deck_node.name = "StructuralDeck"
	deck_node.mesh = deck
	if deck_material != null:
		deck_node.material_override = deck_material
	else:
		deck_node.set_meta("material_required", true)
	root.add_child(deck_node)

	var deck_collision := CollisionShape3D.new()
	deck_collision.name = "DeckCollision"
	var deck_shape := BoxShape3D.new()
	deck_shape.size = deck.size
	deck_collision.shape = deck_shape
	root.add_child(deck_collision)

	var plank_count := maxi(8, int(ceil(length_m / 1.15)))
	for plank_index in range(plank_count):
		var plank := BoxMesh.new()
		plank.size = Vector3(width_m - 0.12, 0.055, length_m / float(plank_count) - 0.035)
		var plank_node := MeshInstance3D.new()
		plank_node.name = "DeckPlank_%02d" % plank_index
		plank_node.mesh = plank
		plank_node.position = Vector3(0.0, 0.245, -length_m * 0.5 + (float(plank_index) + 0.5) * length_m / float(plank_count))
		if deck_material != null:
			plank_node.material_override = deck_material
		root.add_child(plank_node)

	var pile_count := maxi(3, int(ceil(length_m / 5.0)) + 1)
	for side_sign in [-1.0, 1.0]:
		for pile_index in range(pile_count):
			var z_offset := -length_m * 0.5 + float(pile_index) * length_m / float(pile_count - 1)
			var pile := CylinderMesh.new()
			pile.top_radius = 0.22
			pile.bottom_radius = 0.30
			pile.height = 2.6
			pile.radial_segments = 8
			var pile_node := MeshInstance3D.new()
			pile_node.name = "SupportPile"
			pile_node.mesh = pile
			pile_node.position = Vector3(side_sign * (width_m * 0.5 - 0.35), -0.95, z_offset)
			if timber_material != null:
				pile_node.material_override = timber_material
			root.add_child(pile_node)

	for side_sign in [-1.0, 1.0]:
		for end_sign in [-1.0, 1.0]:
			var post := CylinderMesh.new()
			post.top_radius = 0.16
			post.bottom_radius = 0.20
			post.height = 1.15
			post.radial_segments = 8
			var post_node := MeshInstance3D.new()
			post_node.name = "MooringPost"
			post_node.mesh = post
			post_node.position = Vector3(side_sign * (width_m * 0.5 - 0.28), 0.78, end_sign * (length_m * 0.5 - 0.35))
			if timber_material != null:
				post_node.material_override = timber_material
			root.add_child(post_node)

	return root


static func _add_pier_fittings(root: Node3D, pier_id: String, width: float, length: float, timber: Material, deck_material: Material) -> void:
	if pier_id == "main_loading_pier":
		# A compact timber cargo derrick, scaled to the loading pier.
		for side in [-1.0, 1.0]:
			_add_prop_box(root, "CraneLeg", Vector3(0.34, 5.4, 0.34), Vector3(side * 1.25, 2.9, -length * 0.18), timber, deg_to_rad(side * -7.0))
		_add_prop_box(root, "CraneCrossbeam", Vector3(3.2, 0.42, 0.42), Vector3(0, 5.55, -length * 0.18), timber, 0.0)
		_add_prop_box(root, "CraneBrace", Vector3(0.22, 2.5, 0.22), Vector3(0.65, 4.15, -length * 0.18), timber, deg_to_rad(-28.0))
		_add_prop_cylinder(root, "CranePulley", 0.38, 0.22, Vector3(0.0, 5.15, -length * 0.18), deck_material)
		_add_prop_box(root, "CraneRope", Vector3(0.055, 2.2, 0.055), Vector3(0.0, 3.9, -length * 0.18), deck_material, 0.0)
		for index in range(3):
			_add_prop_box(root, "CargoCrate_%d" % index, Vector3(0.9, 0.85, 0.9), Vector3(-width * 0.22 + float(index) * 0.95, 0.9, length * 0.27), timber, 0.0)
	elif pier_id == "fishers_pier":
		for side in [-1.0, 1.0]:
			_add_prop_box(root, "NetDryingPost", Vector3(0.14, 2.4, 0.14), Vector3(side * (width * 0.34), 1.45, -length * 0.12), timber, 0.0)
		_add_prop_box(root, "NetDryingBeam", Vector3(width * 0.72, 0.14, 0.14), Vector3(0, 2.55, -length * 0.12), timber, 0.0)
		_add_prop_box(root, "FishGuttingTable", Vector3(1.6, 0.16, 0.8), Vector3(width * 0.22, 1.0, length * 0.25), deck_material, 0.0)
		_add_prop_box(root, "FishBarrel", Vector3(0.58, 0.82, 0.58), Vector3(-width * 0.22, 0.78, length * 0.28), timber, 0.0)
	elif pier_id == "ferry_landing":
		_add_prop_box(root, "FerryLanternPost", Vector3(0.16, 2.8, 0.16), Vector3(0, 1.7, -length * 0.35), timber, 0.0)
		_add_prop_box(root, "FerryLantern", Vector3(0.42, 0.5, 0.42), Vector3(0, 3.15, -length * 0.35), deck_material, 0.0)
		_add_prop_cylinder(root, "MooringRingBase", 0.24, 0.55, Vector3(0, 0.72, length * 0.32), deck_material)


static func _add_prop_box(parent: Node3D, name: String, size: Vector3, position: Vector3, material: Material, rotation_z: float) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var visual := MeshInstance3D.new()
	visual.name = name
	visual.mesh = mesh
	visual.position = position
	visual.rotation.z = rotation_z
	if material != null:
		visual.material_override = material
	parent.add_child(visual)


static func _add_prop_cylinder(parent: Node3D, name: String, radius: float, height: float, position: Vector3, material: Material) -> void:
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 16
	var visual := MeshInstance3D.new()
	visual.name = name
	visual.mesh = mesh
	visual.position = position
	if material != null:
		visual.material_override = material
	parent.add_child(visual)
