extends RigidBody2D

var velocidad = 600.0
var cuantoAumenta = 15

func _ready():
	mover_pelota()

func mover_pelota():
	linear_velocity = Vector2(velocidad, -velocidad)

func gameOver():
	if position.y > 730:
		get_tree().change_scene_to_file("res://Mapa/GameOver.tscn")

func _physics_process(delta):
	velocidad += cuantoAumenta * delta
	linear_velocity = linear_velocity.normalized() * velocidad
	
	gameOver()
