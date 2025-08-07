extends PlayerState

var attack_pressed: String

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	print(name)
	
	attack_pressed = ""
	_attack(attack_comp.LMA_2)
	
	await attack_comp.animation_finished
	
	if attack_pressed:
		finished.emit(attack_pressed)
	elif not player.is_on_floor():
		finished.emit(FALLING)
	else:
		finished.emit(WALKING)

func physics_update(delta: float) -> void:
	move_comp.move_body(player, Vector3.ZERO, attack_comp.LMA_2.hori_impulse, delta)

func _on_move_input(direction : Vector3):
	move_comp.move_dir = direction

func _on_jump_pressed():
	pass

func _on_light_melee_attack_pressed():
	attack_pressed = LMA_3
func _on_heavy_melee_attack_pressed():
	attack_pressed = HMA_2

func exit() -> void:
	super.exit()
