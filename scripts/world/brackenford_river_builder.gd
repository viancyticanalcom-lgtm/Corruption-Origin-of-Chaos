extends RefCounted
class_name BrackenfordRiverBuilder

## Builds a provisional river surface and submerged bed from authored centerline points.
## Shoreline sculpting, water shaders, foam, reflections and boat navigation remain separate work.

static func build_river(alignment: Dictionary, water_material: Material = null, bed_material: Material = null, samples_per_segment: int = 5) -> Node3D:
	var points: Array = alignment.get("centerline_points", [])
	if points.size() < 2:
		push_warning("Brackenford river needs at least two centerline points.")
		return Node3D.new()

	var sampled := _sample_centerline(points, maxi(samples_per_segment, 2))
	if sampled.size() < 2:
		return Node3D.new()

	var root := Node3D.new()
	root.name = "BrackenfordRiver"
	root.set_meta("river_status", "water_and_bed_blockout")
	root.set_meta("final_art_ready", false)
	root.set_meta("navigation_ready", false)

	var water_mesh := _build_strip(sampled, true)
	if water_mesh != null:
		var water_node := MeshInstance3D.new()
		water_node.name = "WaterSurface"
		water_node.mesh = water_mesh
		if water_material != null:
			water_node.material_override = water_material
		else:
			water_node.set_meta("material_required", true)
		root.add_child(water_node)

	var bed_mesh := _build_strip(sampled, false)
	if bed_mesh != null:
		var bed_body := StaticBody3D.new()
		bed_body.name = "RiverbedBody"
		var bed_node := MeshInstance3D.new()
		bed_node.name = "Riverbed"
		bed_node.mesh = bed_mesh
		if bed_material != null:
			bed_node.material_override = bed_material
		else:
			bed_node.set_meta("material_required", true)
		bed_body.add_child(bed_node)
		var collision := CollisionShape3D.new()
		collision.name = "RiverbedCollision"
		collision.shape = bed_mesh.create_trimesh_shape()
		bed_body.add_child(collision)
		root.add_child(bed_body)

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
			result.append(_interpolate_point(p0, p1, p2, p3, t))
	result.append(points[points.size() - 1].duplicate(true))
	return result


static func _interpolate_point(p0: Dictionary, p1: Dictionary, p2: Dictionary, p3: Dictionary, t: float) -> Dictionary:
	var a: Vector2 = Vector2(p0.position[0], p0.position[1])
	var b: Vector2 = Vector2(p1.position[0], p1.position[1])
	var c: Vector2 = Vector2(p2.position[0], p2.position[1])
	var d: Vector2 = Vector2(p3.position[0], p3.position[1])
	return {
		"position": _catmull_rom(a, b, c, d, t),
		"width_m": lerpf(float(p1.width_m), float(p2.width_m), t),
		"depth_m": lerpf(float(p1.depth_m), float(p2.depth_m), t)
	}


static func _catmull_rom(a: Vector2, b: Vector2, c: Vector2, d: Vector2, t: float) -> Vector2:
	var t2 := t * t
	var t3 := t2 * t
	return 0.5 * ((2.0 * b) + (-a + c) * t + (2.0 * a - 5.0 * b + 4.0 * c - d) * t2 + (-a + 3.0 * b - 3.0 * c + d) * t3)


static func _build_strip(points: Array[Dictionary], water_surface: bool) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var waterline := float(0.04)
	for index in range(points.size() - 1):
		var current: Dictionary = points[index]
		var next: Dictionary = points[index + 1]
		var center: Vector2 = current.position
		var next_center: Vector2 = next.position
		var tangent := (next_center - center).normalized()
		if tangent.length_squared() < 0.0001:
			continue
		var side := Vector2(-tangent.y, tangent.x)
		var half_width := float(current.width_m) * 0.5
		var next_half_width := float(next.width_m) * 0.5
		var depth := float(current.depth_m)
		var next_depth := float(next.depth_m)
		var left_a := center + side * half_width
		var right_a := center - side * half_width
		var left_b := next_center + side * next_half_width
		var right_b := next_center - side * next_half_width
		var y_a := waterline if water_surface else -depth
		var y_b := waterline if water_surface else -next_depth
		var a := Vector3(left_a.x, y_a, left_a.y)
		var b := Vector3(right_a.x, y_a, right_a.y)
		var c := Vector3(left_b.x, y_b, left_b.y)
		var d := Vector3(right_b.x, y_b, right_b.y)
		surface.add_vertex(a)
		surface.add_vertex(c)
		surface.add_vertex(b)
		surface.add_vertex(b)
		surface.add_vertex(c)
		surface.add_vertex(d)
	surface.generate_normals()
	return surface.commit()
