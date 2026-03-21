extends Control


func _on_button_jogar_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/mundo.tscn")
	pass # Replace with function body.


func _on_button_2_sair_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
