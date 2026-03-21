extends CharacterBody3D

var pulo_duplo: int = 0
var checkpoint: Vector3
var vidas: int = 5
var chaves_coletadas: int = 0
var attack: bool = false
var morto: bool = false

@onready var texto_hud = $HUD/Label
@onready var timer_hud = $TimerHUD

@onready var pivot: Node3D = $Pivot
@onready var magia: Marker3D = $Pivot/Magia
@export var cena_magia: PackedScene

@onready var animation_player: AnimationPlayer = $Pivot/mago/AnimationPlayer



const SPEED = 7.0
const JUMP_VELOCITY = 5.0

func _physics_process(delta: float) -> void:
	if morto:
		return

	if not is_on_floor():
		velocity += get_gravity() * delta

	if not attack:
		movimento(delta)
		pulo()

	move_and_slide()


	ataque()
	animacoes()
	queda()

func movimento(delta: float) -> void:
	var input_dir = Input.get_vector("esquerda", "direita", "frente", "trás")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		var angulo_alvo = atan2(direction.x, direction.z)
		pivot.rotation.y = lerp_angle(pivot.rotation.y, angulo_alvo, 10.0 * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

func pulo() -> void:
# 1. Zera o contador de pulos sempre que o Mago pisar no chão firme
	if is_on_floor():
		pulo_duplo = 0
		
	# 2. Se o botão for apertado E o limite de 2 pulos não tiver sido atingido:
	if Input.is_action_just_pressed("pular") and pulo_duplo < 2:
		velocity.y = JUMP_VELOCITY
		pulo_duplo += 1
		
		# 3. Força a animação a recomeçar se o pulo for dado no meio do ar
		if not is_on_floor():
			animation_player.stop() # Para a pose de queda atual
			animation_player.play("Jump") # Reinicia o impulso
func ataque() -> void:
	if Input.is_action_just_pressed("atacar") and not attack:
		attack = true
		animation_player.play("Attack")
		$SONS/SomAtaque.play()
		
		await get_tree().create_timer(0.4).timeout
		
		var varinha = cena_magia.instantiate()
		get_tree().root.add_child(varinha)
		varinha.global_transform = magia.global_transform
		
		await animation_player.animation_finished
		attack = false

func animacoes() -> void:
	if attack:
		return
		
	if is_on_floor():
		if velocity.x != 0 or velocity.z != 0:
			animation_player.play("Walk")
		else:
			animation_player.play("Idle")
	else:
		if animation_player.assigned_animation != "Jump":
			animation_player.play("Jump")

func queda() -> void:
	if global_position.y < -2.462:
		dano()

func dano():
	vidas -= 1
	hud("Vidas: " + str(vidas))
	if morto:
		return
	if vidas <= 0:
		morto = true
		animation_player.play("Death1")
		await animation_player.animation_finished
		get_tree().change_scene_to_file("res://cenas/tela_derrota.tscn")

func hud(mensagem: String) -> void:
	texto_hud.text = mensagem
	texto_hud.show()
	timer_hud.start()


func _ready() -> void:
	animation_player.play("IdleAnim2")
	checkpoint = global_position

func _on_checkpoint_body_entered(body: Node3D) -> void:
	if body == self:
		checkpoint = global_position
		print("checkpoint salvo")


func _on_buraco_body_entered(body: Node3D) -> void:
	if body == self:
		dano()
		global_position = checkpoint
	pass # Replace with function body.

func _on_button_sair_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/menu.tscn")
	pass # Replace with function body.


func _on_timer_hud_timeout() -> void:
	texto_hud.hide()
	pass # Replace with function body.
