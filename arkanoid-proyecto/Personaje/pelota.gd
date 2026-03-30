extends RigidBody2D

var VELOCIDAD = 600.0
const AUMENTO = 15

func _ready() -> void:
	gravity_scale = 0
	linear_damp = 0
	top_level = true
	contact_monitor = true
	max_contacts_reported = 4
	linear_velocity = Vector2(VELOCIDAD, -VELOCIDAD).normalized() * VELOCIDAD

func _physics_process(delta: float) -> void:
	VELOCIDAD += AUMENTO * delta
	linear_velocity = linear_velocity.normalized() * VELOCIDAD
	if position.y > 730:
		get_tree().change_scene_to_file("res://Mapa/GameOver.tscn")
	
	
	
