extends Area3D

var CanvLayer: CanvasLayer
var planet_data : PlanetData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CanvLayer = get_parent().CanvLayer
	if not CanvLayer:
		print("No canv layer!")
		print(1)
		return
	print("Has Canv Layer!")
	print(CanvLayer.get_path())
	print(1)
	planet_data = get_parent().planet_data
	if not planet_data:
		print("No planet data!")
		print(1)
		return
	print("Has Planet Data!")
	
	print(1)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		if CanvLayer:
			var nameplanet : Label = CanvLayer.get_child(1).get_child(0).get_child(0)
			var quote : Label = CanvLayer.get_child(1).get_child(0).get_child(1)
			nameplanet.text = planet_data.nameplanet
			quote.text = planet_data.planetquote
		
	
		
