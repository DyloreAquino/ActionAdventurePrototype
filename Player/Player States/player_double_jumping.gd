extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	move_comp.jump_body(player, move_comp.jump_impulse)
	print("Double Jumping")

func physics_update(delta: float) -> void:
	# Allow player movement input
	var speed = move_comp.run_speed
	move_comp.move_body(player, move_comp.move_dir, speed, delta)
	
	## State change conditions
	if player.velocity.y <= 0:
		finished.emit(FALLING)
	elif player.is_on_floor():
		print("on floor")
		finished.emit(RUNNING)

func _on_move_input(direction : Vector3):
	move_comp.move_dir = direction

func _on_dash_pressed():
	if dash_comp.can_dash:
		finished.emit(DASHING)

func _on_sprint_pressed():
	pass

func exit() -> void:
	super.exit()
