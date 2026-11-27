@tool
extends Resource
class_name PlanetData
var min_height := 99999.0
var max_height := 0.0
@export var planet_color :GradientTexture1D:
	set(val):
		planet_color = val
		emit_changed()
		if planet_noise != null:
			for n in planet_noise:
				if n != null and not n.is_connected("changed", on_data_changed):
					n.connect("changed", on_data_changed)
		
		
@export var planet_noise : Array[PlanetNoise] :
	set(val):
		planet_noise = val
		emit_changed()
		if planet_noise != null:
			for n in planet_noise:
				if n != null and not n.is_connected("changed", on_data_changed):
					n.connect("changed", on_data_changed)

func on_data_changed():
	emit_changed()
@export var planetquote := "" : 
	set(val):
		planetquote = val
		emit_signal("changed")
@export var nameplanet:String	
@export var radius := 1 : 
	set(val):
		radius = val
		emit_signal("changed")
@export var isStar := false : 
	set(val):
		isStar = val
		emit_signal("changed")

@export var SOIradius := 1 : 
	set(val):
		SOIradius = val
		emit_signal("changed")
@export var gravity := 1 : 
	set(val):
		gravity = val
		emit_signal("changed")
@export var res := 50 :
	set(val):
		res = val
		emit_signal("changed")

func point_on_planet(point_on_sphere: Vector3) -> Vector3:
	var elevation : float = 0.0
	
	if planet_noise == null:
		return point_on_sphere * radius
		
	for n in planet_noise:
		
		if n == null or n.noise == null:
			continue
			
		if not n.is_connected("changed", on_data_changed):
			n.connect("changed", on_data_changed)
			
		var level_elevation = n.noise.get_noise_3dv(point_on_sphere * (n.displacementMult * 100.0))
		level_elevation = (level_elevation + 1.0) * 0.5
		level_elevation = pow(level_elevation, 2.5)
		level_elevation = max(0.0, level_elevation - n.minHeight)
		elevation += level_elevation
		
		
	return point_on_sphere * radius * (1.0 + elevation)
