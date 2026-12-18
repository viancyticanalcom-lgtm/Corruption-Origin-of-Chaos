extends RefCounted
class_name BrackenfordStreetMeshBuilder

## Builds walkable street ribbons from the exterior manifest.
## Assign authored materials by surface key; this script does not invent final art.
## Coordinates in the manifest are [x, z, y] and are converted to Godot Vector3(x, y, z).

static func build_streets(exterior: Dictionary, surface_materials: Dictionary = {}) -> Node3D:
	var root := Node3D.new()
	root.name = "BrackenfordStreets"

	var nodes: Dictionary = {}
	for entry in exterior.get("street_nodes", []):
		if not entry is Dictionary:
			continue
		var raw_position: Variant = entry.get("position", [])
		if not raw_position is Array or raw_position.size() != 3:
			push_warning("Street node %s has an invalid position." % str(entry.get("id", "")))
			continue
		nodes[str(entry.get("id", ""))] = Vector3(
			float(raw_position[0]),
			float(raw_position[2]),
			float(raw_position[1])
		)

	for edge in exterior.get("street_edges", []):
		if not edge is Dictionary:
			continue
		var edge_id := str(edge.get("id", ""))
		var from_id := str(edge.get("from", ""))
		var to_id := str(edge.get("to", ""))
		if not nodes.has(from_id) or not nodes.has(to_id):
			push_warning("Street edge %s skipped: endpoint is missing." % edge_id)
			continue

		var width := float(edge.get("width_m", 0.0))
		if width < 1.8:
			push_warning("Street edge %s skipped: width is below pedestrian minimum." % edge_id)
			continue

		var start: Vector3 = nodes[from_id]
		var finish: Vector3 = nodes[to_id]
		if start.distance_to(finish) < 0.1:
			push_warning("Street edge %s skipped: endpoints are too close." % edge_id)
			continue

		var surface_key := str(edge.get("surface", ""))
		var mesh := _make_ribbon(start, finish, width)
		if mesh == null:
			continue

		var body := StaticBody3D.new()
		body.name = edge_id
		body.set_meta("manifest_edge_id", edge_id)
		body.set_meta("surface_key", surface_key)
		body.set_meta("route_type", str(edge.get("route_type", "")))
		root.add_child(body)

		var mesh_instance := MeshInstance3D.new()
		mesh_instance.name = "RoadSurface"
		mesh_instance.mesh = mesh
		if surface_materials.has(surface_key):
			mesh_instance.material_override = surface_materials[surface_key]
		else:
			mesh_instance.set_meta("material_required", surface_key)
		body.add_child(mesh_instance)

		var collision := CollisionShape3D.new()
		collision.name = "RoadCollision"
		collision.shape = mesh.create_trimesh_shape()
		body.add_child(collision)

	return root


static func _make_ribbon(start: Vector3, finish: Vector3, width: float) -> ArrayMesh:
	var direction := finish - start
	direction.y = 0.0
	if direction.length_squared() < 0.0001:
		return null

	var side := Vector3(-direction.z, 0.0, direction.x).normalized() * (width * 0.5)
	var crown := 0.035
	var left_start := start - side
	var right_start := start + side
	var left_end := finish - side
	var right_end := finish + side
	var center_start := start + Vector3.UP * crown
	var center_end := finish + Vector3.UP * crown

	var vertices := PackedVector3Array([
		left_start, center_start, left_end,
		center_start, center_end, left_end,
		center_start, right_start, center_end,
		right_start, right_end, center_end
	])
	var indices := PackedInt32Array([
		0, 1, 2,
		3, 4, 5,
		6, 7, 8,
		9, 10, 11
	])
	var uvs := PackedVector2Array([
		Vector2(0, 0), Vector2(0.5, 0), Vector2(0, 1),
		Vector2(0.5, 0), Vector2(0.5, 1), Vector2(0, 1),
		Vector2(0.5, 0), Vector2(1, 0), Vector2(0.5, 1),
		Vector2(1, 0), Vector2(1, 1), Vector2(0.5, 1)
	])

	var arrays: Array = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_INDEX] = indices
	arrays[Mesh.ARRAY_TEX_UV] = uvs

	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	mesh.surface_set_material(0, _default_road_material())
	return mesh


static func _default_road_material() -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.34, 0.32, 0.29, 1.0)
	material.roughness = 0.92
	return material
