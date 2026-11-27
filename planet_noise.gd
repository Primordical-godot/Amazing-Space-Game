@tool
extends Resource
class_name PlanetNoise
@export_range(0.0,1.0,0.01) var displacementMult: float= 1.0:
		set(val):
			displacementMult = val
			emit_signal("changed")

@export var minHeight: float = 1.0:
		set(val):
			minHeight = val
			emit_signal("changed")
@export var noise:FastNoiseLite:
		set(val):
			noise = val
			
			if noise != null and not noise.is_connected("changed", _on_noise_changed):
				noise.connect("changed", _on_noise_changed)
				 
func _on_noise_changed() -> void:
	emit_signal("changed")
