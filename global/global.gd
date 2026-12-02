extends Node

signal pontuacao_mudou(nova_pontuacao:  int)
signal maior_pontuacao_mudou(nova_pontuacao: int)
signal vida_mudou(nova_quantia: int)
signal config_som_mudou(som: float)
signal config_musica_mudou(musica: float)

const SAVE_PATH: String = "user://save_file.cfg"
const SECAO_RECORDES: String = "recordes"
const MAIOR_PONTUACAO: String = "maior_pontuacao"
const SECAO_CONFIG: String = "configuracoes"
const VOLUME_SOM: String = "volume_som"
const VOLUME_MUSICA: String = "volume_musica"

var _config: ConfigFile = ConfigFile.new()
var _pontuacao: int = 0
var _maior_pontuacao: int = 0
var _vol_som: float = 100
var _vol_musica:float = 100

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
	_config.set_value(SECAO_CONFIG, VOLUME_SOM, _vol_som)
	_config.set_value(SECAO_CONFIG, VOLUME_MUSICA, _vol_musica)
	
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

func get_config_som() -> float:
	return _vol_som

func mudar_vol_som(quantidade: float) -> void:
	_vol_som = quantidade
	config_som_mudou.emit(_vol_som)
	
func get_config_musica() -> float:
	return _vol_musica

func mudar_vol_musica(quantidade: float) -> void:
	_vol_musica = quantidade
	config_musica_mudou.emit(_vol_musica)
