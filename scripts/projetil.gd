extends Area3D
var velocidade: float = 15.0

func _process(delta):
	global_position += -global_transform.basis.z * velocidade * delta

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("inimigos"):
		return
	if body.is_in_group("player"):
		if body.has_method("dano"):
			body.dano()
	queue_free()
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	queue_free()
	pass # Replace with function body.
