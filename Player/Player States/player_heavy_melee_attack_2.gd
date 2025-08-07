extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	print(name)
	
	_attack(attack_comp.HMA_2)
	
	await attack_comp.animation_finished
	
	if not player.is_on_floor():
		finished.emit(FALLING)
	else:
		finished.emit(WALKING)

func physics_update(delta: float) -> void:
	move_comp.move_body(player, Vector3.ZERO, attack_comp.HMA_2.hori_impulse, delta)

func _on_jump_pressed():
	pass

func _on_light_melee_attack_pressed():
	pass
func _on_heavy_melee_attack_pressed():
	pass

func exit() -> void:
	super.exit()
