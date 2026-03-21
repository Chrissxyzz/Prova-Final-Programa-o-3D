extends Area3D

@export_multiline var mensagem: String = ""
@export var panel: Panel
@export var texto: Label

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("tutorial ativo")
		texto.text = mensagem
		panel.show()
	pass 

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		panel.hide()
	pass
