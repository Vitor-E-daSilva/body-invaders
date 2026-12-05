extends Node2D

@export var cenas: Dictionary = {}

@onready var cena: Node2D = $Cena

var _tela_atual: Node = null
var _cena_extra: Node = null

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	ControladorSom.alterar_volume("Musica", Global.get_config_musica())
	ControladorSom.alterar_volume("SFX", Global.get_config_som())
	_abrir_menu()

func _abrir_menu() -> void:
	if is_instance_valid(_tela_atual):
		cena.remove_child(_tela_atual)
		_tela_atual.queue_free()
	
	var _cena_escolhida = cenas["menu"].instantiate()
	cena.add_child(_cena_escolhida)
	_tela_atual = _cena_escolhida
	_tela_atual.iniciar.connect(_iniciar_fases)
	_tela_atual.estatisticas.connect(_abrir_estatisticas)
	_tela_atual.opcoes.connect(_abrir_configuracoes)
	_tela_atual.sair.connect(_sair)

func _iniciar_fases() -> void:
	if is_instance_valid(_tela_atual):
		cena.remove_child(_tela_atual)
		_tela_atual.queue_free()
	
	var _cena_escolhida = cenas["fases"].instantiate()
	cena.add_child(_cena_escolhida)
	_tela_atual = _cena_escolhida
	_tela_atual.vitoria.connect(_mostrar_tela_vitoria.call_deferred)
	_tela_atual.derrota.connect(_mostrar_game_over.call_deferred)
	_tela_atual.estatisticas.connect(_abrir_estatisticas)
	_tela_atual.opcoes.connect(_abrir_configuracoes)
	_tela_atual.sair.connect(_abrir_menu)
	
func _abrir_configuracoes() -> void:
	_cena_extra = cenas["config"].instantiate()
	cena.add_child(_cena_extra)
	_cena_extra.voltar.connect(_focar_botao)
	_cena_extra.process_mode = Node.PROCESS_MODE_ALWAYS

func _abrir_estatisticas() -> void:
	_cena_extra = cenas["estat"].instantiate()
	cena.add_child(_cena_extra)
	_cena_extra.voltar.connect(_focar_botao)
	_cena_extra.process_mode = Node.PROCESS_MODE_ALWAYS

func _mostrar_tela_vitoria() -> void:
	if is_instance_valid(_tela_atual):
		_tela_atual.queue_free()
		cena.remove_child(_tela_atual)
		
	_tela_atual = cenas["vitoria"].instantiate()
	cena.add_child(_tela_atual)
	_tela_atual.sair.connect(_abrir_menu)	

func _mostrar_game_over() -> void:
	if is_instance_valid(_tela_atual):
		_tela_atual.queue_free()
		cena.remove_child(_tela_atual)
		
	_tela_atual = cenas["gameover"].instantiate()
	cena.add_child(_tela_atual)
	_tela_atual.sair.connect(_abrir_menu)

func _focar_botao() -> void:
	_tela_atual.focar_botao()

func _sair() -> void:
	get_tree().quit()
