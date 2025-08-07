extends Node

@export var offset_distance: Vector3 = Vector3(0, 1.5, 3)
@export var follow_speed: float = 2.0
@export_range(-50, 20) var min_vertical_clamp: float = -50.0
@export_range(-50, 20) var max_vertical_clamp: float = 20.0
@export var mouse_sensitivity: float = 0.002
@export var vertical_error: float = 1.2

@onready var target: Node3D = owner
@onready var handle: Node3D = $Handle
@onready var camera: Camera3D = $Handle/Camera3D
@onready var camera_raycast: RayCast3D = $Handle/RayCast3D

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera.position = offset_distance
	camera_raycast.position = offset_distance - camera_raycast.target_position

func _physics_process(delta: float) -> void:
	var target_position = target.global_position
	
	handle.global_position = lerp(handle.global_position, 
								target_position, 
								delta * follow_speed * 4)

func _process(delta):
	if camera_raycast.is_colliding():
		camera.global_position = lerp(camera.global_position,
								camera_raycast.get_collision_point(),
								delta * follow_speed * 10)
	else:
		var real_offset = offset_distance
		real_offset.z -= handle.rotation.x * vertical_error
		camera.position = lerp(camera.position, real_offset, delta * follow_speed * 4)

func _input(event):
	if event is InputEventMouseMotion:
		handle.rotation.y -= event.screen_relative.x * mouse_sensitivity
		handle.rotation.x -= event.screen_relative.y * mouse_sensitivity
		handle.rotation_degrees.x = clampf(handle.rotation_degrees.x, min_vertical_clamp, max_vertical_clamp)
