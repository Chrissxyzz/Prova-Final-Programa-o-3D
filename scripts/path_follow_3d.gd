extends PathFollow3D

@export var velocidade: float = 2.0

func _process(delta):
	progress += velocidade * delta
