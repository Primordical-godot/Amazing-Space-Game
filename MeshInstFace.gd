@tool
extends MeshInstance3D
class_name PlanetMeshFace
@export var normal: Vector3
var spin:bool
@onready var area3d = $"../Area3D"
@onready var area3dcoll = $"../Area3D/CollisionShape3D"
func regen_mesh(planet_data:PlanetData):
	
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)	
	var vertex_array := PackedVector3Array()
	var uv_array := PackedVector2Array()
	var normal_array := PackedVector3Array()
	var index_array := PackedInt32Array()
	var res := planet_data.res
	var num_vertices := res * res
	var num_indices := (res-1) * (res-1) * 6
	normal_array.resize(num_vertices)
	uv_array.resize(num_vertices)
	vertex_array.resize(num_vertices)
	index_array.resize(num_indices)
	var tri_index = 0
	var axisA := Vector3(normal.y,normal.z,normal.x)
	var axisB := normal.cross(axisA)
	for y in range(res):
		for x in range(res):
			var i = x + y * res
			var percent := Vector2(x,y) / (res-1)
			var pointoncube :Vector3= normal + (percent.x-0.5) * 2.0 * axisA + (percent.y-0.5) * 2.0 * axisB
			var pointonsphere:Vector3= pointoncube.normalized()
			var point_on_planet = planet_data.point_on_planet(pointonsphere)
			
			
			vertex_array[i] = point_on_planet
			normal_array[i] = point_on_planet.normalized()
			
			var l = point_on_planet.length()
			if l < planet_data.min_height:
				planet_data.min_height = l
			if l > planet_data.max_height:
				planet_data.max_height = l
			
			
			
			
			if x != res-1 and y != res-1:
				index_array[tri_index+2] = i
				index_array[tri_index+1] = i+res+1
				index_array[tri_index] = i+res
				
				index_array[tri_index+5] = i
				index_array[tri_index+4] = i+1
				index_array[tri_index+3] = i+res+1
				tri_index += 6

	arrays[Mesh.ARRAY_VERTEX] = vertex_array
	arrays[Mesh.ARRAY_NORMAL] = normal_array
	arrays[Mesh.ARRAY_TEX_UV] = uv_array
	arrays[Mesh.ARRAY_INDEX] = index_array
	call_deferred("_update_mesh",arrays,planet_data)
	
func _update_mesh(arrays:Array,planet_data : PlanetData):
	var _mesh := ArrayMesh.new()
	
	_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
	self.mesh = _mesh
	if material_override:
		material_override = material_override.duplicate()
	material_override.set_shader_parameter("min_height",planet_data.min_height)
	material_override.set_shader_parameter("max_height",planet_data.max_height)
	material_override.set_shader_parameter("isSun",planet_data.isStar)
	material_override.set_shader_parameter("height_color",planet_data.planet_color)
	for child in get_children():
		if child is StaticBody3D:
			child.queue_free()
	create_trimesh_collision()

	
	
