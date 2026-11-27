extends Node3D

@export var player: CharacterBody3D
@export var threshold := 1000.0	
var global_world_offset: Vector3 = Vector3.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not player:
		return
	var player_pos = player.global_transform.origin
	
	var ppos_sq = player_pos.length_squared()
	if ppos_sq > (threshold*threshold):
		
		_shift_world(player_pos)
		
func _shift_world(offset: Vector3):
	global_position -= offset
	player.global_transform.origin -= offset
	global_world_offset += offset
