class_name HitboxComponent extends Area3D

@export var damage : int = 10

@onready var collision_shape : CollisionShape3D = $CollisionShape3D

func _ready():
	deactivate_hit()

func activate_hit():
	collision_shape.disabled = false

func deactivate_hit():
	collision_shape.disabled = true
