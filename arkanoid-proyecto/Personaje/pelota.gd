extends RigidBody2D

var velocidadDePelota = 600.0
const AUMENTO = 15

func _ready() -> void:
	gravity_scale = 0 # Esto es para que no haya gravedad y la pelota solamente rebote
	linear_damp = 0 # esto es para que la pelota no frene
	top_level = true # la pelota aca es indepeiente de la nube
	contact_monitor = true 
	max_contacts_reported = 1
	linear_velocity = Vector2(velocidadDePelota, -velocidadDePelota).normalized() * velocidadDePelota

func _physics_process(delta: float) -> void:
	velocidadDePelota += AUMENTO * delta
	linear_velocity = linear_velocity.normalized() * velocidadDePelota
	if position.y > 730:
		get_tree().change_scene_to_file("res://Mapa/GameOver.tscn")
	
	
	
