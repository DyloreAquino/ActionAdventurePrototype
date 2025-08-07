extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	print("Falling")

func physics_update(delta: float) -> void:
	# Allow player movement input
	var speed = move_comp.run_speed
	move_comp.move_body(player, move_comp.move_dir, speed, delta)
	
	## State change conditions
	if player.is_on_floor():
		finished.emit(RUNNING)

func _on_move_input(direction : Vector3):
	move_comp.move_dir = direction

func _on_light_melee_attack_pressed():
	pass
func _on_heavy_melee_attack_pressed():
	pass
func _on_sprint_pressed():
	pass

func exit() -> void:
	super.exit()
