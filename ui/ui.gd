extends Node2D

signal despausar
signal estatisticas
signal config
signal sair

@onready var hud: Control = $CanvasLayerNivel/Control/HUD
@onready var container_vida: HBoxContainer = $CanvasLayerNivel/Control/HUD/MarginContainer2/ContainerVida
@onready var label_pontuacao: Label = $CanvasLayerNivel/Control/HUD/MarginContainer/LabelPontos
@onready var transicao: Control = $CanvasLayerNivel/Control/Transicao
@onready var trans_pontuacao: Label = $CanvasLayerNivel/Control/Transicao/MarginContainer/LabelPontuacao
@onready var trans_maior_pontuacao: Label = $CanvasLayerNivel/Control/Transicao/MarginContainer2/LabelMaiorPontuacao
@onready var menu: Control = $CanvasLayerNivel/Control/Menu
@onready var botao_continuar: Button = $CanvasLayerNivel/Control/Menu/CenterContainer/VBoxContainer/ButtonContinuar
@onready var botao_estat: Button = $CanvasLayerNivel/Control/Menu/CenterContainer/VBoxContainer/ButtonEstat 
@onready var botao_config: Button = $CanvasLayerNivel/Control/Menu/CenterContainer/VBoxContainer/ButtonCfg
@onready var botao_sair: Button = $CanvasLayerNivel/Control/Menu/CenterContainer/VBoxContainer/ButtonMenu

var _tela_atual: Control = null
var _vida_atual: int = 3
var _pontuacao_atual: int = 0
var _ignorar_mudanca: bool = true

func _ready() -> void:
	Global.pontuacao_mudou.connect(_atualizar_pontuacao)
	Global.vida_mudou.connect(_atualizar_vida)
	_atualizar_vida(_vida_atual)
	_atualizar_pontuacao(_pontuacao_atual)
	botao_continuar.pressed.connect(_despausar)
	botao_estat.pressed.connect(_abrir_estatisticas)
	botao_config.pressed.connect(_abrir_configuracoes)
	botao_sair.pressed.connect(_sair)
	get_viewport().gui_focus_changed.connect(_foco_mudou)
	chamar_hud()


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

func chamar_hud() -> void:
	if is_instance_valid(_tela_atual):
		_tela_atual.visible = false
		_tela_atual.process_mode = Node.PROCESS_MODE_DISABLED
		
	_tela_atual = hud
	_tela_atual.process_mode = Node.PROCESS_MODE_INHERIT
	_tela_atual.visible = true
	
func chamar_menu() -> void:
	if is_instance_valid(_tela_atual):
		_tela_atual.visible = false
		_tela_atual.process_mode = Node.PROCESS_MODE_DISABLED
	
	_tela_atual = menu
	_tela_atual.visible = true
	_tela_atual.process_mode = Node.PROCESS_MODE_ALWAYS
	botao_continuar.grab_focus()

func chamar_transicao() -> void:
	if is_instance_valid(_tela_atual):
		_tela_atual.visible = false
		_tela_atual.process_mode = Node.PROCESS_MODE_DISABLED
	
	_tela_atual = transicao
	trans_pontuacao.text = str("Pontuação: ",Global.get_pontuacao())
	if Global.get_pontuacao() == Global.get_maior_pontuacao():
		trans_maior_pontuacao.text = str("Maior Pontuação: ", Global.get_maior_pontuacao(), "(NOVA!)")
	else:
		trans_maior_pontuacao.text = str("Maior Pontuação: ", Global.get_maior_pontuacao())
	
	_tela_atual.visible = true
	

func focar_botao() -> void:
	botao_continuar.grab_focus()
	
func _despausar() -> void:
	chamar_hud()
	despausar.emit()

func _abrir_estatisticas() -> void:
	estatisticas.emit()
	
func _abrir_configuracoes() -> void:
	config.emit()
	
func _sair() -> void:
	sair.emit()

func _foco_mudou(_node: Node) -> void:
	if _ignorar_mudanca:
		_ignorar_mudanca = false
		return
	
	ControladorSom.tocar_ui(ControladorSom.navegacao)
 
