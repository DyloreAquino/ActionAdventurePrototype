extends PlayerState

func enter(previous_state_path : String, data := {}) -> void:
	super.enter(previous_state_path, data)
	
	player.velocity = Vector3.ZERO
	print(name)

func physics_update(delta: float) -> void:
	move_comp.move_body(player, Vector3.ZERO, 0, delta)
	
	## State change conditions
	if not player.is_on_floor():
		finished.emit(FALLING)

func _on_move_input(direction : Vector3):
	if direction:
		finished.emit(WALKING)

func _on_sprint_pressed():
	pass

func exit() -> void:
	super.exit()
