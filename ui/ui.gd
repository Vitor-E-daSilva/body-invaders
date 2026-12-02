extends CanvasLayer

@onready var container_vida: HBoxContainer = $Control/HUD/MarginContainer2/ContainerVida
@onready var label_pontuacao: Label = $Control/HUD/MarginContainer/LabelPontos
@onready var gameover: Control = $Control/GameOver
@onready var nivel_concluido: Control = $Control/NivelConcluido
@onready var menu: Control = $Control/Menu

var _tela_atual: Control = null
var _vida_atual: int = 3
var _pontuacao_atual: int = 0

func _ready() -> void:
	Global.pontuacao_mudou.connect(_atualizar_pontuacao)
	Global.vida_mudou.connect(_atualizar_vida)
	_atualizar_vida(_vida_atual)
	_atualizar_pontuacao(_pontuacao_atual)

func _atualizar_vida(quantia: int) -> void:
	_vida_atual = quantia
	var vida1 = container_vida.get_child(0)
	var vida2 = container_vida.get_child(1)
	var vida3 = container_vida.get_child(2)
	vida1.visible = _vida_atual >= 1
	vida2.visible = _vida_atual >= 2
	vida3.visible = _vida_atual >= 3
	
func _atualizar_pontuacao(quantidade: int) -> void:
	_pontuacao_atual = quantidade
	label_pontuacao.text = str("pt:", _pontuacao_atual)

func chamar_menu() -> void:
	if is_instance_valid(_tela_atual):
		_tela_atual.visible = false
		_tela_atual.process_mode = Node.PROCESS_MODE_DISABLED
		_tela_atual = null
	
	_tela_atual = menu
	_tela_atual.process_mode = Node.PROCESS_MODE_INHERIT
