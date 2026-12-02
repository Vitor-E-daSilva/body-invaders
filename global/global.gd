extends Node

signal pontuacao_mudou(nova_pontuacao)
signal maior_pontuacao_mudou(nova_pontuacao)
signal vida_mudou(nova_quantia)

const SAVE_PATH: String = "user://save_file.cfg"
const SECAO_RECORDES: String = "recordes"
const MAIOR_PONTUACAO: String = "maior_pontuacao"

var _config: ConfigFile = ConfigFile.new()
var _pontuacao: int = 0
var _maior_pontuacao: int = 0

func _ready() -> void:
	carregar_recordes()

func carregar_recordes() -> void:
	var erro: Error = _config.load(SAVE_PATH)
	if erro == OK:
		_maior_pontuacao = _config.get_value(SECAO_RECORDES, MAIOR_PONTUACAO, 0)
	else:
		_maior_pontuacao = 0

func salvar_recordes() -> void:
	_config.set_value(SECAO_RECORDES, MAIOR_PONTUACAO, _maior_pontuacao)
	var erro: Error = _config.save(SAVE_PATH)
	if erro != OK:
		push_error("Erro ao salvar")

func get_pontuacao() -> int:
	return _pontuacao

func get_maior_pontuacao() -> int:
	return _pontuacao
	
func adicionar_pontos(pontos: int):
	_pontuacao += pontos
	pontuacao_mudou.emit(_pontuacao)
	
	if _pontuacao > _maior_pontuacao:
		_maior_pontuacao = _pontuacao
		maior_pontuacao_mudou.emit(_maior_pontuacao)
		
func resetar():
	_pontuacao = 0
	pontuacao_mudou.emit(_pontuacao)

func mudar_vida(_quantia: int) -> void:
	vida_mudou.emit(_quantia)
