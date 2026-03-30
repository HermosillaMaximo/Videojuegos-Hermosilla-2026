extends CharacterBody2D

const VELOCIDAD = 400
const LIMITE_IZQUIERDA = -700
const LIMITE_DERECHA = 1500

@onready var sprite = $Sprite2D

func _physics_process(delta: float) -> void:
	velocity = Vector2.ZERO

	if Input.is_action_pressed("ui_left"):
		velocity.x = -VELOCIDAD
		sprite.flip_h = true

	if Input.is_action_pressed("ui_right"):
		velocity.x = VELOCIDAD
		sprite.flip_h = false

	move_and_slide()

	if position.x < LIMITE_IZQUIERDA:
		position.x = LIMITE_IZQUIERDA
	if position.x > LIMITE_DERECHA:
		position.x = LIMITE_DERECHA
