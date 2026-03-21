extends CharacterBody3D

@export var cena_projetil: PackedScene
@onready var pivot_tiro: Marker3D = $pivot_tiro
@onready var timer_tiro: Timer = $Timer_tiro

var radar_jogador = null

func _process(_delta):
	if radar_jogador:
		var posicao_alvo = radar_jogador.global_position
		posicao_alvo.y = global_position.y
		look_at(posicao_alvo)

func _on_raio_body_entered(body):
	if body.is_in_group("player"):
		print("player entrou na mira")
		radar_jogador = body
		timer_tiro.start()

func _on_raio_body_exited(body):
	if body.is_in_group("player"):
		print("player fora da mira")
		radar_jogador= null
		timer_tiro.stop()

func _on_timer_tiro_timeout():
	print("instanciando tiro...")
	var tiro = cena_projetil.instantiate()
	tiro.global_transform = pivot_tiro.global_transform
	get_tree().root.add_child(tiro)

func morrer():
	queue_free()
