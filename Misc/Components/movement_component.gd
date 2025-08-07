extends Node
class_name MovementComponent

@export var walk_speed : float = 3.0
@export var run_speed : float = 5.0
@export var sprint_speed : float = 8.0
@export var jump_impulse : float = 14.0

var move_dir : Vector3
var last_move_dir : Vector3 = Vector3.FORWARD

func _process(delta):
	if not move_dir.length_squared() < 0.01:
		last_move_dir = move_dir.normalized()
	else:
		move_dir = move_dir.normalized()

func move_body(body: CharacterBody3D, direction: Vector3, speed: float, delta):
	# Allow body movement
	var velocity = direction * speed
	body.velocity.x = lerp(body.velocity.x, velocity.x, delta * Global.friction)
	body.velocity.z = lerp(body.velocity.z, velocity.z, delta * Global.friction)
	look_at_move_direction(body, delta)
	do_gravity_on_body(body, delta)
	activate_movement_on_body(body)

func look_at_move_direction(body: CharacterBody3D, delta: float):
	var look_direction = body.velocity * Vector3(1, 0, 1)
	if look_direction.length_squared() < 0.01:
		return

	if body.mesh:
		var mesh = body.mesh
		
		var current_forward = -mesh.global_transform.basis.z.normalized()
		var target_forward = -look_direction.normalized()
		
		var t = clamp(12.0 * delta, 0.0, 1.0)
		var slerped_direction = current_forward.slerp(target_forward, t)

		var target_pos = mesh.global_transform.origin + slerped_direction
		mesh.look_at(target_pos, Vector3.UP)

func jump_body(body: CharacterBody3D, impulse: float):
	body.velocity.y = impulse

func push_body(body: CharacterBody3D, impulse: float, direction: Vector3):
	body.velocity = direction * impulse

func do_gravity_on_body(body: CharacterBody3D, delta):
	# Do gravity
	body.velocity.y -= Global.gravity * delta

func activate_movement_on_body(body: CharacterBody3D):
	body.move_and_slide()
