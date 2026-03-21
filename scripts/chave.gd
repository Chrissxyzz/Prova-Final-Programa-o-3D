extends Area3D

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.chaves_coletadas += 1 
		body.hud("Chaves: " + str(body.chaves_coletadas) + "/3")
		$keyOGA/Circle_016.hide()
		$CollisionShape3D.set_deferred("disabled", true)
		if has_node("SomMoeda"):
			$SomMoeda.play()
			await $SomMoeda.finished
		queue_free()
