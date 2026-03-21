extends AnimatableBody3D

@export var movimento: Vector3 = Vector3(5, 0, 0)
@export var tempo: float = 2.0

func _ready():
	var tween = create_tween().set_loops()
	tween.tween_property(self, "position", position + movimento, tempo)
	tween.tween_property(self, "position", position, tempo)
