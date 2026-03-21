extends Area3D

@onready var animacao: AnimationPlayer = $WoodenDoor2/AnimationPlayer
var porta_aberta: bool = false

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		if porta_aberta:
			return
		if body.chaves_coletadas >= 3:
			porta_aberta = true
			animacao.play("ArmatureAction")
			if body.has_method("hud"):
				body.hud("Você venceu! Escapou da floresta.")
			await animacao.animation_finished
			await get_tree().create_timer(2.0).timeout
			get_tree().change_scene_to_file("res://cenas/tela_vitoria.tscn")
		else:
			if body.has_method("hud"):
				body.hud("Trancada! Encontre as 3 chaves.")
