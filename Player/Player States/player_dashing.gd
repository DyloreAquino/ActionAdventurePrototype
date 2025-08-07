extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	print("Dashing")
	if not player.is_on_floor():
		move_comp.jump_body(player, 10.0)
	start_dash_timer()

func physics_update(delta: float) -> void:
	# Allow player movement input
	var speed = dash_comp.dash_speed
	if move_comp.last_move_dir:
		move_comp.move_body(player, move_comp.last_move_dir, speed, delta)

func start_dash_timer():
	await get_tree().create_timer(dash_comp.dash_duration).timeout
	
	if player.is_on_floor():
		finished.emit(RUNNING)
	else:
		finished.emit(FALLING)

func _on_jump_pressed():
	pass
func _on_move_input(direction):
	pass
func _on_sprint_pressed():
	pass
func _on_light_melee_attack_pressed():
	pass
func _on_heavy_melee_attack_pressed():
	pass

func exit() -> void:
	super.exit()
	move_comp.move_dir *= 0
