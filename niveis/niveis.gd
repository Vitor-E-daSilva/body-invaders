extends Node2D

signal vitoria
signal derrota
signal estatisticas
signal opcoes
signal sair

@export var niveis: Array[PackedScene]
@export var sprite_vida: Image

@onready var nivel: Node = $Nivel
@onready var ui: Node2D = $UI
@onready var transicao: Timer =$Transicao

var _nivel_atual: int = 1
var _nivel_ativo: Node = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_PAUSABLE
	get_tree().paused = false
	ui.despausar.connect(_despausar)
	ui.estatisticas.connect(_chamar_estatisticas)
	ui.config.connect(_chamar_config)
	ui.sair.connect(_sair)
	
	transicao.timeout.connect(_timer_transicao)
	
	_iniciar_nivel()

func _iniciar_nivel() -> void:
	if is_instance_valid(_nivel_ativo):
		nivel.remove_child(_nivel_ativo)
		_nivel_ativo.queue_free()
			
	var nivel_escolhido = _escolher_nivel()
	_nivel_ativo = nivel_escolhido.instantiate()
	nivel.add_child(_nivel_ativo)
	
	_nivel_ativo.nivel_concluido.connect(_nivel_concluido, CONNECT_ONE_SHOT)
	_nivel_ativo.nivel_falho.connect(_derrota, CONNECT_ONE_SHOT)
	_nivel_ativo.nivel_pausado.connect(_pausar)
	
func _escolher_nivel() -> PackedScene:
	return niveis[_nivel_atual - 1 ]

func _nivel_concluido() -> void:
	_nivel_atual += 1
	Global.atualizar_niveis_concluidos()  
	Global.salvar_recordes()
	if _nivel_atual > niveis.size():
		Global.resetar()
		vitoria.emit()
	else:
		_chamar_transicao()

func _chamar_transicao() -> void:
	ui.chamar_transicao()
	transicao.start()

func _timer_transicao() -> void:
	transicao.stop()
	_iniciar_nivel()
	ui.chamar_hud()

func _derrota() -> void:
	Global.salvar_recordes()
	Global.resetar()
	get_tree().paused = true
	derrota.emit()
	queue_free()
	
func _pausar() -> void:
	Global.salvar_recordes()
	ui.chamar_menu()

func _despausar() -> void:
	_nivel_ativo._pausado = false
	_nivel_ativo.get_tree().paused = false

func _chamar_estatisticas() -> void:
	estatisticas.emit()
	
func _chamar_config() -> void:
	opcoes.emit()
	
func focar_botao() -> void:
	ui.focar_botao()

func _sair() -> void:
	get_tree().paused = false
	Global.salvar_recordes()
	Global.resetar()
	sair.emit()
