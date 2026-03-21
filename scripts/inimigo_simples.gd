extends Area3D

var velocidade: float = 5.0

@onready var animacao = $boar/AnimationPlayer

var atacando: bool = false 

func _ready() -> void:
	animacao.play("walk") 

func _process(delta: float) -> void:
	if not atacando:
		var caminho = get_parent()
		if caminho is PathFollow3D:
			caminho.progress += velocidade * delta

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		atacando = true
		animacao.play("attack")
		if body.has_method("dano"):
			body.dano()

		await animacao.animation_finished
		
		atacando = false
		animacao.play("walk")

func morrer():
	queue_free()
