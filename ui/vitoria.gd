extends Node2D

signal sair

@onready var creditos: Node2D = $Creditos
@onready var vitoria: AnimatedSprite2D = $Creditos/Vitoria
@onready var agradecimento: Sprite2D = $Creditos/Agradecimento
@onready var timer_inicio: Timer = $TimerInicio
@onready var timer_movimento: Timer = $TimerMovimento
@onready var timer_fim: Timer = $TimerFim

func _ready() -> void:
	vitoria.play("default")
	timer_inicio.timeout.connect(_iniciar_movimento)
	timer_movimento.timeout.connect(_mover)
	timer_fim.timeout.connect(_sair)
	timer_inicio.start()
	timer_fim.start()
	ControladorSom.tocar_musica(ControladorSom.vitoria)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ataque"):
		sair.emit()

func _iniciar_movimento() -> void:
	timer_inicio.stop()
	timer_movimento.start()

func _mover() -> void:
	creditos.position.y -= 1
	if agradecimento.global_position.y <= 180.0:
		timer_movimento.stop()
	
func _sair() -> void:
	sair.emit()
