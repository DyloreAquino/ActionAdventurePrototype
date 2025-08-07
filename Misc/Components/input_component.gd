extends Node
class_name InputComponent

signal move_input(Vector3)
signal jump_pressed()
signal sprint_pressed()
signal dash_pressed()
signal light_melee_attack_pressed()
signal heavy_melee_attack_pressed()

func _physics_process(delta):
	var input_direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var camera_forward := deg_to_rad(get_viewport().get_camera_3d().global_rotation_degrees.y)
	var move_direction := Vector3(input_direction.x, 0, input_direction.y).rotated(Vector3.UP, camera_forward)
	emit_signal("move_input", move_direction)
	
	if Input.is_action_just_pressed("jump"):
		emit_signal("jump_pressed")
	
	if Input.is_action_just_pressed("sprint"):
		emit_signal("sprint_pressed")
	
	if Input.is_action_just_pressed("dash"):
		emit_signal("dash_pressed")
	
	if Input.is_action_just_pressed("light_melee_attack"):
		emit_signal("light_melee_attack_pressed")
	
	if Input.is_action_just_pressed("heavy_melee_attack"):
		emit_signal("heavy_melee_attack_pressed")
