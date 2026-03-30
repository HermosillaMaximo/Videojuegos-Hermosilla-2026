extends RigidBody2D

var velocidad_enX = 600.0
var velocidad_enY = -600.0
const aumento_velocidad = 15

func _ready():
	mover_pelota()


func mover_pelota():
	linear_velocity = Vector2(velocidad_enX, velocidad_enY)

func aumentarVelocidadP(delta):
	velocidad_enX += aumento_velocidad * delta
	velocidad_enY += aumento_velocidad * delta
	linear_velocity = Vector2(velocidad_enX, velocidad_enY)

func gameOver():
	if position.y > 730:
		get_tree().change_scene_to_file("res://Mapa/GameOver.tscn")

func _physics_process(delta):
	aumentarVelocidadP(delta)
	gameOver()
