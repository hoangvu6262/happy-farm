@tool
extends Node3D

@export var gate_points: PackedVector3Array
@export var house_points: PackedVector3Array
@export var warehouse_points: PackedVector3Array
@export var village_points: PackedVector3Array
@export var path_material: Material
@export var gate_approach_x: float = 2.82

func _ready() -> void:
	_draw_ribbon("GatePath", gate_points, 0.62, 0.0)
	_draw_ribbon("HousePath", house_points, 0.58, 0.001)
	_draw_ribbon("WarehousePath", warehouse_points, 0.56, 0.002)
	_draw_ribbon("VillagePath", village_points, 0.82, 0.003)

func get_yard_approach(start: Vector3) -> PackedVector3Array:
	var house := _bake(house_points)
	var gate := _bake(gate_points)
	house.reverse()
	gate.reverse()
	var result := PackedVector3Array()
	for point in house:
		result.append(to_global(point))
	for i in range(1, gate.size()):
		if gate[i].x >= gate_approach_x:
			result.append(to_global(gate[i]))
	var nearest_index := 0
	var nearest_distance := INF
	for i in result.size():
		var distance := result[i].distance_squared_to(start)
		if distance < nearest_distance:
			nearest_index = i
			nearest_distance = distance
	return result.slice(nearest_index)

func _bake(points: PackedVector3Array) -> PackedVector3Array:
	var curve := Curve3D.new()
	curve.bake_interval = 0.16
	for i in points.size():
		var previous := points[maxi(0, i - 1)]
		var following := points[mini(points.size() - 1, i + 1)]
		var tangent := (following - previous) / 6.0
		curve.add_point(points[i], -tangent, tangent)
	return curve.get_baked_points()

func _draw_ribbon(path_name: String, points: PackedVector3Array, width: float, height_offset: float) -> void:
	var center := _bake(points)
	if center.size() < 2:
		return
	var left := PackedVector3Array()
	var right := PackedVector3Array()
	for i in center.size():
		var tangent := center[mini(i + 1, center.size() - 1)] - center[maxi(0, i - 1)]
		var half_width := width * (0.5 + sin(float(i) * 0.47) * 0.055)
		var edge := Vector3.UP.cross(tangent.normalized()) * half_width
		var point := center[i] + Vector3.UP * height_offset
		left.append(point - edge)
		right.append(point + edge)

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_material(path_material)
	for i in range(center.size() - 1):
		for vertex: Vector3 in [left[i], left[i + 1], right[i], right[i], left[i + 1], right[i + 1]]:
			surface.set_normal(Vector3.UP)
			surface.add_vertex(vertex)
	var ribbon := MeshInstance3D.new()
	ribbon.name = path_name
	ribbon.mesh = surface.commit()
	add_child(ribbon)
