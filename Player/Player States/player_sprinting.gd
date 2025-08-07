extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	print("sprinting")

func physics_update(delta: float) -> void:
	# Allow player movement input
	var speed = move_comp.sprint_speed
	if move_comp.move_dir:
		move_comp.move_body(player, move_comp.move_dir, speed, delta)
	
	## State change conditions
	if not player.is_on_floor():
		finished.emit(FALLING)

func _on_sprint_pressed():
	finished.emit(RUNNING)

func exit() -> void:
	super.exit()
