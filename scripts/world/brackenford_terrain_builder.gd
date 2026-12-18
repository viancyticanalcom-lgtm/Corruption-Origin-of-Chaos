extends RefCounted
class_name BrackenfordTerrainBuilder

## Creates a continuous terrain foundation from district elevation anchors.
## This is a smooth blockout surface, not final sculpted terrain or a riverbed.
## Supply an authored terrain material before treating the scene as presentable.

static func build_terrain(
	exterior: Dictionary,
	site_plan: Dictionary,
	terrain_material: Material = null,
	cell_size_m: float = 8.0,
	edge_margin_m: float = 45.0
) -> Node3D:
	var anchors := _collect_anchors(exterior)
	if anchors.size() < 3:
		push_warning("Brackenford terrain needs at least three district elevation anchors.")
		return Node3D.new()

	var bounds := _collect_bounds(exterior, site_plan, anchors, edge_margin_m)
	var width := maxi(2, int(ceil((bounds.max_x - bounds.min_x) / maxf(cell_size_m, 2.0))) + 1)
	var depth := maxi(2, int(ceil((bounds.max_z - bounds.min_z) / maxf(cell_size_m, 2.0))) + 1)

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	for z_index in range(depth - 1):
		for x_index in range(width - 1):
			var x0 := bounds.min_x + float(x_index) * cell_size_m
			var x1 := minf(bounds.min_x + float(x_index + 1) * cell_size_m, bounds.max_x)
			var z0 := bounds.min_z + float(z_index) * cell_size_m
			var z1 := minf(bounds.min_z + float(z_index + 1) * cell_size_m, bounds.max_z)

			var p00 := Vector3(x0, _sample_height(Vector2(x0, z0), anchors), z0)
			var p10 := Vector3(x1, _sample_height(Vector2(x1, z0), anchors), z0)
			var p01 := Vector3(x0, _sample_height(Vector2(x0, z1), anchors), z1)
			var p11 := Vector3(x1, _sample_height(Vector2(x1, z1), anchors), z1)

			surface.add_vertex(p00)
			surface.add_vertex(p01)
			surface.add_vertex(p10)

			surface.add_vertex(p10)
			surface.add_vertex(p01)
			surface.add_vertex(p11)

	surface.generate_normals()
	var terrain_mesh := surface.commit()
	if terrain_mesh == null:
		push_warning("Brackenford terrain mesh could not be generated.")
		return Node3D.new()

	var root := Node3D.new()
	root.name = "BrackenfordTerrain"
	root.set_meta("terrain_status", "continuous_elevation_blockout")
	root.set_meta("cell_size_m", cell_size_m)
	root.set_meta("district_anchor_count", anchors.size())

	var body := StaticBody3D.new()
	body.name = "TerrainBody"
	root.add_child(body)

	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "TerrainSurface"
	mesh_instance.mesh = terrain_mesh
	if terrain_material != null:
		mesh_instance.material_override = terrain_material
	else:
		mesh_instance.set_meta("material_required", true)
	body.add_child(mesh_instance)

	var collision := CollisionShape3D.new()
	collision.name = "TerrainCollision"
	collision.shape = terrain_mesh.create_trimesh_shape()
	body.add_child(collision)

	return root


static func _collect_anchors(exterior: Dictionary) -> Array[Dictionary]:
	var anchors: Array[Dictionary] = []
	for district in exterior.get("districts", []):
		if not district is Dictionary:
			continue
		var center: Variant = district.get("center", [])
		if not center is Array or center.size() != 2:
			continue
		anchors.append({
			"position": Vector2(float(center[0]), float(center[1])),
			"height": float(district.get("elevation_m", 0.0))
		})
	return anchors


static func _collect_bounds(
	exterior: Dictionary,
	site_plan: Dictionary,
	anchors: Array[Dictionary],
	margin: float
) -> Dictionary:
	var min_x := INF
	var max_x := -INF
	var min_z := INF
	var max_z := -INF

	for anchor in anchors:
		var point: Vector2 = anchor["position"]
		min_x = minf(min_x, point.x)
		max_x = maxf(max_x, point.x)
		min_z = minf(min_z, point.y)
		max_z = maxf(max_z, point.y)

	for node in exterior.get("street_nodes", []):
		if not node is Dictionary:
			continue
		var position: Variant = node.get("position", [])
		if not position is Array or position.size() < 2:
			continue
		min_x = minf(min_x, float(position[0]))
		max_x = maxf(max_x, float(position[0]))
		min_z = minf(min_z, float(position[1]))
		max_z = maxf(max_z, float(position[1]))

	for plot in site_plan.get("building_plots", []):
		if not plot is Dictionary:
			continue
		var center: Variant = plot.get("center", [])
		if not center is Array or center.size() != 2:
			continue
		min_x = minf(min_x, float(center[0]))
		max_x = maxf(max_x, float(center[0]))
		min_z = minf(min_z, float(center[1]))
		max_z = maxf(max_z, float(center[1]))

	return {
		"min_x": min_x - margin,
		"max_x": max_x + margin,
		"min_z": min_z - margin,
		"max_z": max_z + margin
	}


static func _sample_height(point: Vector2, anchors: Array[Dictionary]) -> float:
	var weighted_height := 0.0
	var total_weight := 0.0

	for anchor in anchors:
		var anchor_position: Vector2 = anchor["position"]
		var distance_squared := point.distance_squared_to(anchor_position)
		if distance_squared < 0.0001:
			return float(anchor["height"])
		var weight := 1.0 / pow(distance_squared + 36.0, 1.5)
		weighted_height += float(anchor["height"]) * weight
		total_weight += weight

	if total_weight <= 0.0:
		return 0.0
	return weighted_height / total_weight
