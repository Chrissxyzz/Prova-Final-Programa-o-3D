extends Node3D

@onready var panel: Panel = $TelaTutorial/Panel
@onready var texto: Label = $TelaTutorial/Panel/Texto


func _on_tutorial_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("tutorial ativo")
		texto.text = "pinto"
		panel.show()
	pass # Replace with function body.


func _on_tutorial_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("tutorial desativo")
		panel.hide()
	pass # Replace with function body.
