class_name AttackComponent extends AnimationPlayer

@onready var LMA_1: AttackData = $LMA_1
@onready var LMA_2: AttackData = $LMA_2
@onready var LMA_3: AttackData = $LMA_3
@onready var HMA_1: AttackData = $HMA_1
@onready var HMA_2: AttackData = $HMA_2

func attack(attack_data: AttackData):
	play(attack_data.attack_name)
	print(attack_data.attack_name)
