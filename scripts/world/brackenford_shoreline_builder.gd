extends RefCounted
class_name BrackenfordShorelineBuilder

## Adds a provisional north-bank quay wall and south-bank gravel/mud shelves.
## These are transition blockouts; final sculpted terrain, authored rocks, reeds and materials remain required.

static func build_shoreline(alignment: Dictionary, wall_material: Material = null, gravel_material: Material = null, mud_material: Material = null) -> Node3D:
	var controls: Array = alignment.get("centerline_points", [])
	if controls.size() < 2:
		push_warning("Brackenford shoreline needs at least two river control points.")
		return Node3D.new()

	var sampled := _sample_centerline(controls, 6)
	var root := Node3D.new()
	root.name = "BrackenfordShoreline"
	root.set_meta("shoreline_status", "bank_transition_blockout")
	root.set_meta("final_art_ready", false)
	root.set_meta("terrain_seam_verified", false)

	var wall_group := StaticBody3D.new()
	wall_group.name = "NorthQuayRetainingWall"
	wall_group.set_meta("material_required", wall_material == null)
	var wall_segments := 0
	for index in range(sampled.size() - 1):
		var a: Dictionary = sampled[index]
		var b: Dictionary = sampled[index + 1]
		var center: Vector2 = (a.position + b.position) * 0.5
		if _near_pier_opening(center, controls, alignment.get("pier_placement_proposals", [])):
			continue
		var tangent := (b.position - a.position).normalized()
		if tangent.length_squared() < 0.0001:
			continue
		var north := _north_normal(tangent)
		var segment_length := a.position.distance_to(b.position) + 0.12
		var bank_edge := center + north * (lerpf(float(a.width_m), float(b.width_m), 0.5) * 0.5)
		var wall_center := bank_edge + north * 0.55
		var basis := Basis(Vector3(tangent.x, 0.0, tangent.y), Vector3.UP, Vector3(north.x, 0.0, north.y))
		var segment := StaticBody3D.new()
		segment.name = "QuayWallSegment_%03d" % wall_segments
		segment.transform = Transform3D(basis, Vector3(wall_center.x, 0.48, wall_center.y))
		var mesh := BoxMesh.new()
		mesh.size = Vector3(segment_length, 1.55, 0.85)
		var visual := MeshInstance3D.new()
		visual.name = "MasonryBlockout"
		visual.mesh = mesh
		if wall_material != null:
			visual.material_override = wall_material
		else:
			visual.set_meta("material_required", true)
		segment.add_child(visual)
		var collision := CollisionShape3D.new()
		collision.name = "WallCollision"
		var shape := BoxShape3D.new()
		shape.size = mesh.size
		collision.shape = shape
		segment.add_child(collision)
		wall_group.add_child(segment)
		wall_segments += 1
	root.add_child(wall_group)

	var south_shelf := _build_bank_shelf(sampled, false, 4.2)
	if south_shelf != null:
		var south_node := MeshInstance3D.new()
		south_node.name = "SouthBankGravelShelf"
		south_node.mesh = south_shelf
		if gravel_material != null:
			south_node.material_override = gravel_material
		else:
			south_node.set_meta("material_required", true)
		root.add_child(south_node)

	var north_terrace := _build_bank_shelf(sampled, true, 2.0)
	if north_terrace != null:
		var terrace_node := MeshInstance3D.new()
		terrace_node.name = "NorthBankUpperTransition"
		terrace_node.mesh = north_terrace
		if mud_material != null:
			terrace_node.material_override = mud_material
		else:
			terrace_node.set_meta("material_required", true)
		root.add_child(terrace_node)

	root.set_meta("north_wall_segment_count", wall_segments)
	root.set_meta("south_shelf_width_m", 4.2)
	root.set_meta("north_transition_width_m", 2.0)
	return root


static func _sample_centerline(points: Array, subdivisions: int) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for index in range(points.size() - 1):
		var p0: Dictionary = points[maxi(index - 1, 0)]
		var p1: Dictionary = points[index]
		var p2: Dictionary = points[index + 1]
		var p3: Dictionary = points[mini(index + 2, points.size() - 1)]
		for step in range(subdivisions):
			var t := float(step) / float(subdivisions)
			var position := _catmull_rom(Vector2(p0.position[0], p0.position[1]), Vector2(p1.position[0], p1.position[1]), Vector2(p2.position[0], p2.position[1]), Vector2(p3.position[0], p3.position[1]), t)
			result.append({
				"position": position,
				"width_m": lerpf(float(p1.width_m), float(p2.width_m), t)
			})
	var last: Dictionary = points[points.size() - 1]
	result.append({"position": Vector2(last.position[0], last.position[1]), "width_m": float(last.width_m)})
	return result


static func _catmull_rom(a: Vector2, b: Vector2, c: Vector2, d: Vector2, t: float) -> Vector2:
	var t2 := t * t
	var t3 := t2 * t
	return 0.5 * ((2.0 * b) + (-a + c) * t + (2.0 * a - 5.0 * b + 4.0 * c - d) * t2 + (-a + 3.0 * b - 3.0 * c + d) * t3)


static func _north_normal(tangent: Vector2) -> Vector2:
	var normal := Vector2(-tangent.y, tangent.x)
	if normal.y < 0.0:
		normal = -normal
	return normal


static func _near_pier_opening(position: Vector2, controls: Array, proposals: Array) -> bool:
	for proposal in proposals:
		if not proposal is Dictionary or proposal.get("bank", "") != "north":
			continue
		for control in controls:
			if control is Dictionary and str(control.get("id", "")) == str(proposal.get("near_centerline_point", "")):
				var anchor := Vector2(control.position[0], control.position[1])
				var radius := float(control.width_m) * 0.5 + 4.0
				if position.distance_to(anchor) < radius:
					return true
	return false


static func _build_bank_shelf(points: Array[Dictionary], north_bank: bool, shelf_width: float) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in range(points.size() - 1):
		var a: Dictionary = points[index]
		var b: Dictionary = points[index + 1]
		var tangent := (b.position - a.position).normalized()
		if tangent.length_squared() < 0.0001:
			continue
		var north := _north_normal(tangent)
		var outward := north if north_bank else -north
		var half_a := float(a.width_m) * 0.5
		var half_b := float(b.width_m) * 0.5
		var inner_a := a.position + outward * half_a
		var inner_b := b.position + outward * half_b
		var outer_a := inner_a + outward * shelf_width
		var outer_b := inner_b + outward * shelf_width
		var y_inner_a := 0.02 if north_bank else -0.10
		var y_inner_b := 0.02 if north_bank else -0.10
		var y_outer_a := 0.35 if north_bank else 0.12
		var y_outer_b := 0.35 if north_bank else 0.12
		var v0 := Vector3(inner_a.x, y_inner_a, inner_a.y)
		var v1 := Vector3(outer_a.x, y_outer_a, outer_a.y)
		var v2 := Vector3(inner_b.x, y_inner_b, inner_b.y)
		var v3 := Vector3(outer_b.x, y_outer_b, outer_b.y)
		surface.add_vertex(v0)
		surface.add_vertex(v2)
		surface.add_vertex(v1)
		surface.add_vertex(v1)
		surface.add_vertex(v2)
		surface.add_vertex(v3)
	surface.generate_normals()
	return surface.commit()
