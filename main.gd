extends Node2D

@export var cenas: Dictionary = {}

@onready var cena: Node2D = $Cena

var _tela_atual: Node = null
var _cena_extra: Node = null

func _ready() -> void:
	_abrir_menu()

func _abrir_menu() -> void:
	if is_instance_valid(_tela_atual):
		cena.remove_child(_tela_atual)
		_tela_atual.queue_free()
	
	var _cena_escolhida = cenas["menu"].instantiate()
	cena.add_child(_cena_escolhida)
	_tela_atual = _cena_escolhida
	_tela_atual.iniciar.connect(_iniciar_fases)
	_tela_atual.opcoes.connect(_abrir_configuracoes)
	_tela_atual.sair.connect(_sair)

func _iniciar_fases() -> void:
	if is_instance_valid(_tela_atual):
		cena.remove_child(_tela_atual)
		_tela_atual.queue_free()
	
	var _cena_escolhida = cenas["fases"].instantiate()
	cena.add_child(_cena_escolhida)
	_tela_atual = _cena_escolhida

func _abrir_configuracoes() -> void:
	_cena_extra = cenas["config"].instantiate()
	cena.add_child(_cena_extra)
	_cena_extra.voltar.connect(_focar_botao)

func _focar_botao() -> void:
	_tela_atual.focar_botao()

func _sair() -> void:
	get_tree().quit()
