extends CharacterBody2D

const VELOCIDAD = 650
const bordeIzquierdo = -700
const bordeDerecho = 1500

@onready var sprite = $Sprite2D

func _physics_process(delta: float) -> void:
	velocity = Vector2.ZERO
	position.y = 650
	
	# con esto hago que se mueva la nube con las flechitas
	if Input.is_action_pressed("ui_left"):
		velocity.x = -VELOCIDAD
		sprite.flip_h = true

	# con esto hago que se mueva la nube con las flechitas pal otro lado
	if Input.is_action_pressed("ui_right"):
		velocity.x = VELOCIDAD
		sprite.flip_h = false

	move_and_slide()

	if position.x < bordeIzquierdo:
		position.x = bordeIzquierdo
	if position.x > bordeDerecho:
		position.x = bordeDerecho
