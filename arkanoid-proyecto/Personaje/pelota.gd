extends RigidBody2D

const VELOCIDAD = 500

func _ready() -> void:
	gravity_scale = 0
	linear_damp = 0
	angular_damp = 0
	continuous_cd = RigidBody2D.CCD_MODE_CAST_SHAPE
	linear_velocity = Vector2(VELOCIDAD, -VELOCIDAD)

func _physics_process(delta: float) -> void:
	linear_velocity = linear_velocity.normalized() * VELOCIDAD
