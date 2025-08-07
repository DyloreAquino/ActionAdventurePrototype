class_name PlayerState extends State

const IDLE = "Idle"
const WALKING = "Walking"
const RUNNING = "Running"
const SPRINTING = "Sprinting"
const JUMPING = "Jumping"
const DOUBLE_JUMPING = "Double Jumping"
const FALLING = "Falling"
const DASHING = "Dashing"

const LMA_1 = "Light Melee Attack 1"
const LMA_2 = "Light Melee Attack 2"
const LMA_3 = "Light Melee Attack 3"
const HMA_1 = "Heavy Melee Attack 1"
const HMA_2 = "Heavy Melee Attack 2"

var player : Player
var move_comp : MovementComponent
var input_comp : InputComponent
var dash_comp : DashComponent
var attack_comp : AttackComponent

var signal_map := {
	"jump_pressed": Callable(self, "_on_jump_pressed"),
	"move_input": Callable(self, "_on_move_input"),
	"sprint_pressed": Callable(self, "_on_sprint_pressed"),
	"dash_pressed": Callable(self, "_on_dash_pressed"),
	"light_melee_attack_pressed": Callable(self, "_on_light_melee_attack_pressed"),
	"heavy_melee_attack_pressed": Callable(self, "_on_heavy_melee_attack_pressed")
}

func _on_jump_pressed():
	finished.emit(JUMPING)

func _on_move_input(direction: Vector3):
	move_comp.move_dir = direction
	if not direction:
		finished.emit(IDLE)

func _on_sprint_pressed():
	finished.emit(SPRINTING)

func _on_dash_pressed():
	if dash_comp.can_dash:
		finished.emit(DASHING)

func _on_light_melee_attack_pressed():
	finished.emit(LMA_1)

func _on_heavy_melee_attack_pressed():
	finished.emit(HMA_1)

func _ready() -> void:
	await owner.ready
	player = owner as Player
	assert(player != null, "The PlayerState state type must be 
	used only in the player scene. It needs the owner to be a Player node.")
	
	move_comp = player.get_node_or_null("MovementComponent")
	assert(move_comp != null, "Body with a MoveState must have a MovementComponent.")
	
	input_comp = owner.get_node_or_null("InputComponent")
	assert(input_comp != null, "Player must have an Input Component.")
	
	dash_comp = owner.get_node_or_null("DashComponent")
	assert(dash_comp != null, "Player must have an Dash Component.")
	
	attack_comp = owner.get_node_or_null("AttackComponent")
	assert(attack_comp != null, "Player must have an Attack Component.")

func enter(previous_state_path: String, data := {}) -> void:
	super.enter(previous_state_path, data)
	
	for signal_name in signal_map:
		if input_comp and input_comp.has_signal(signal_name):
			input_comp.connect(signal_name, signal_map[signal_name])

func exit() -> void:
	super.exit()
	
	for signal_name in signal_map:
		if input_comp and input_comp.has_signal(signal_name):
			input_comp.disconnect(signal_name, signal_map[signal_name])

func _attack(attack_data: AttackData):
	attack_comp.attack(attack_data)
	move_comp.push_body(player, attack_data.hori_impulse, move_comp.last_move_dir)
	if not player.is_on_floor():
		move_comp.jump_body(player, attack_data.vert_impulse)
