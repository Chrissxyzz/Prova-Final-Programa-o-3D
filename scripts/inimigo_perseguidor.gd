extends CharacterBody3D

const VELOCIDADE = 3.0
var alvo = null

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if alvo:
		var posicao_olhar = alvo.global_position
		posicao_olhar.y = global_position.y 
		look_at(posicao_olhar, Vector3.UP)
		
		var direcao = -transform.basis.z
		velocity.x = direcao.x * VELOCIDADE
		velocity.z = direcao.z * VELOCIDADE
	else:
		velocity.x = move_toward(velocity.x, 0, VELOCIDADE)
		velocity.z = move_toward(velocity.z, 0, VELOCIDADE)

	move_and_slide()


func _on_radar_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		alvo = body
	pass # Replace with function body.


func _on_radar_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		alvo = null
	pass # Replace with function body.


func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		if body.has_method("dano"):
			body.dano()
	pass # Replace with function body.

func morrer():
	queue_free()
