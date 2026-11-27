@tool
extends Node3D


@export var planet_data:PlanetData :
	set(val): 
		planet_data = val
		on_data_changed()
		if planet_data != null and not planet_data.is_connected("changed", on_data_changed):
			planet_data.connect("changed", on_data_changed)


@export var CanvLayer: CanvasLayer:
	set(val):
		CanvLayer = val
		emit_signal("changed")
		if CanvLayer != null and not CanvLayer.is_connected("changed", on_data_changed):
			CanvLayer.connect("changed",on_data_changed)
			

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if planet_data != null:
		planet_data = planet_data.duplicate(true) as PlanetData
	on_data_changed()
@onready var area3d = $Area3D
@onready var area3dcoll = $Area3D/CollisionShape3D
func on_data_changed():
	planet_data.min_height = 99999.0
	planet_data.max_height = 0.0
	
	for child in get_children():
		var face := child as PlanetMeshFace
		if face:	
			face.regen_mesh(planet_data)
	if area3d and area3dcoll:
		area3dcoll.scale = Vector3(planet_data.SOIradius,planet_data.SOIradius,planet_data.SOIradius)
		area3d.gravity = planet_data.gravity
