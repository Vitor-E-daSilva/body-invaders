extends Node

signal pontuacao_mudou(nova_pontuacao:  int)
signal maior_pontuacao_mudou(nova_pontuacao: int)
signal vida_mudou(nova_quantia: int)
signal config_som_mudou(som: float)
signal config_musica_mudou(musica: float)

const SAVE_PATH: String = "user://save_file.cfg"
const SECAO_RECORDES: String = "recordes"
const MAIOR_PONTUACAO: String = "maior_pontuacao"
const INIMIGOS_DERROTADOS: String = "inimigos_derrotados"
const INIMIGOS_BONUS_DERROTADOS: String = "inimigos_bonus_derrotados"
const ONDAS_DERROTADAS: String = "ondas_derrotadas"
const NIVEIS_CONCLUIDOS: String = "niveis_concluidos"
const PROJETEIS_DESTRUIDOS: String = "projeteis_destruidos"
const MORTES: String = "mortes"
const SECAO_CONFIG: String = "configuracoes"
const VOLUME_SOM: String = "volume_som"
const VOLUME_MUSICA: String = "volume_musica"

var _config: ConfigFile = ConfigFile.new()
var _pontuacao: int = 0
var _maior_pontuacao: int = 0
var _inimigos_derrotados: int = 0
var _inimigos_bonus_derrotados: int = 0
var _ondas_derrotadas: int = 0
var _niveis_concluidos: int = 0
var _projeteis_destruidos: int = 0
var _mortes: int = 0
var _vol_som: float = 1.0
var _vol_musica:float = 1.0

func _ready() -> void:
	carregar_recordes()

func carregar_recordes() -> void:
	var erro: Error = _config.load(SAVE_PATH)
	if erro == OK:
		_maior_pontuacao = _config.get_value(SECAO_RECORDES, MAIOR_PONTUACAO, _maior_pontuacao)
		_inimigos_derrotados = _config.get_value(SECAO_RECORDES, INIMIGOS_DERROTADOS, _inimigos_derrotados)
		_inimigos_bonus_derrotados = _config.get_value(SECAO_RECORDES, INIMIGOS_BONUS_DERROTADOS, _inimigos_bonus_derrotados )
		_ondas_derrotadas = _config.get_value(SECAO_RECORDES, ONDAS_DERROTADAS, _ondas_derrotadas)
		_niveis_concluidos = _config.get_value(SECAO_RECORDES, NIVEIS_CONCLUIDOS, _niveis_concluidos)
		_projeteis_destruidos = _config.get_value(SECAO_RECORDES, PROJETEIS_DESTRUIDOS, _projeteis_destruidos)
		_mortes = _config.get_value(SECAO_RECORDES, MORTES, _mortes)
		_vol_musica = _config.get_value(SECAO_CONFIG,VOLUME_MUSICA,_vol_musica)
		_vol_som = _config.get_value(SECAO_CONFIG,VOLUME_SOM,_vol_som)
	else:
		_maior_pontuacao = 100

func salvar_recordes() -> void:
	_config.set_value(SECAO_RECORDES, MAIOR_PONTUACAO, _maior_pontuacao)
	_config.set_value(SECAO_RECORDES, INIMIGOS_DERROTADOS, _inimigos_derrotados)
	_config.set_value(SECAO_RECORDES, INIMIGOS_BONUS_DERROTADOS, _inimigos_bonus_derrotados )
	_config.set_value(SECAO_RECORDES, ONDAS_DERROTADAS, _ondas_derrotadas)
	_config.set_value(SECAO_RECORDES, NIVEIS_CONCLUIDOS, _niveis_concluidos)
	_config.set_value(SECAO_RECORDES, PROJETEIS_DESTRUIDOS, _projeteis_destruidos)
	_config.set_value(SECAO_RECORDES, MORTES, _mortes)
	_config.set_value(SECAO_CONFIG, VOLUME_SOM, _vol_som)
	_config.set_value(SECAO_CONFIG, VOLUME_MUSICA, _vol_musica)
	
	var erro: Error = _config.save(SAVE_PATH)
	if erro != OK:
		push_error("Erro ao salvar")

func get_pontuacao() -> int:
	return _pontuacao

func get_maior_pontuacao() -> int:
	return _maior_pontuacao
	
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

func get_inimigos_derrotados() -> int:
	return _inimigos_derrotados

func atualizar_inimigos_derrotados() -> void:
	_inimigos_derrotados += 1
	
func get_inimigos_bonus_derrotados() -> int:
	return _inimigos_bonus_derrotados

func atualizar_inimigos_bonus_derrotados() -> void:
	_inimigos_bonus_derrotados += 1

func get_ondas_derrotadas() -> int:
	return _ondas_derrotadas

func atualizar_ondas_derrotadas() -> void:
	_ondas_derrotadas += 1

func get_niveis_concluidos() -> int:
	return _niveis_concluidos

func atualizar_niveis_concluidos() -> void:
	_niveis_concluidos += 1
	
func get_projeteis_destruidos() -> int:
	return _projeteis_destruidos
	
func atualizar_projeteis_destruidos() -> void:
	_projeteis_destruidos += 1
	
func get_mortes() -> int:
	return _mortes
	
func atualizar_mortes() -> void:
	_mortes += 1
