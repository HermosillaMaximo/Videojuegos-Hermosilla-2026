extends Area2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("ball"):
		var _rb = body as RigidBody2D
		_rb.linear_velocity = _rb.linear_velocity * -1
		queue_free()
