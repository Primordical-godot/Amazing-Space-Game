extends CharacterBody3D


const SPEED = 10
const JUMP_VELOCITY = 4.5
var yaw: float = 0.0
var pitch: float = 0.0

@onready var head := $Head
func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	up_direction = -get_gravity()
	if not is_on_floor():
		velocity += get_gravity() * delta
	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity += up_direction * JUMP_VELOCITY
	var targBas = align_with_up(global_transform.basis,up_direction)
	targBas = targBas.rotated(up_direction,yaw)
	global_transform.basis = global_transform.basis.orthonormalized().slerp(targBas,10.0 * delta)
	var inpDir = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	var inpVector = (global_transform.basis * Vector3(inpDir.x,0,inpDir.y)).normalized()
	var vertVel = velocity.project(up_direction)
	velocity = vertVel + (inpVector * SPEED)
	yaw = 0
	move_and_slide()
		

	# Handle jump.


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		yaw -= event.relative.x * 0.005
		pitch -= event.relative.y * 0.005
		pitch = clampf(pitch,-89,89)
		head.rotation.x = pitch

	
func align_with_up(current_basis:Basis,new_up: Vector3):
	var new_x := new_up.cross(current_basis.z).normalized()
	var new_z := new_x.cross(new_up).normalized()
	return Basis(new_x,new_up,new_z	)
