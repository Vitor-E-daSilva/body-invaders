extends Node2D

@export var cenas: Dictionary = {}

@onready var cena: Node2D = $Cena

var _tela_atual: Node = null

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

func _iniciar_fases() -> void:
	if is_instance_valid(_tela_atual):
		cena.remove_child(_tela_atual)
		_tela_atual.queue_free()
	
	var _cena_escolhida = cenas["fases"].instantiate()
	cena.add_child(_cena_escolhida)
	_tela_atual = _cena_escolhida
