extends Area3D

@export var velocidade = 15.0

func _process(delta: float) -> void:
	position += -transform.basis.z * velocidade * delta

func _on_body_entered(body: Node3D) -> void:
	print("a bala enconstou em: " , body.name)
	if body.is_in_group("player"):
		return
	if body.is_in_group("inimigos"):
		if body.has_method("morrer"):
			body.morrer()
	queue_free()


func _on_timer_timeout() -> void:
	queue_free()
	pass # Replace with function body.
