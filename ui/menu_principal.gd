extends Node2D

signal iniciar
signal estatisticas
signal opcoes
signal sair

@onready var botao_iniciar: Button = $CanvasLayer/Control/ContainerBotoes/VBoxContainer/MarginContainer/ButtonIniciar
@onready var botao_estat: Button = $CanvasLayer/Control/ContainerBotoes/VBoxContainer/MarginContainer4/ButtonEstatisticas
@onready var botao_config: Button = $CanvasLayer/Control/ContainerBotoes/VBoxContainer/MarginContainer2/ButtonConfig
@onready var botao_sair: Button = $CanvasLayer/Control/ContainerBotoes/VBoxContainer/MarginContainer3/ButtonSair

var _ignorar_mudanca: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	botao_iniciar.grab_focus()
	botao_iniciar.pressed.connect(_solicitar_inicio)
	botao_estat.pressed.connect(_solicitar_estatisticas)
	botao_config.pressed.connect(_abrir_configuracoes)
	botao_sair.pressed.connect(_solicitar_saida)
	_ignorar_mudanca = true
	get_viewport().gui_focus_changed.connect(_foco_mudou)
	ControladorSom.tocar_musica(ControladorSom.menu)

func _solicitar_inicio() -> void:
	ControladorSom.tocar_sfx(ControladorSom.botoes)
	iniciar.emit()

func _solicitar_estatisticas() -> void:
	ControladorSom.tocar_sfx(ControladorSom.botoes)
	estatisticas.emit()
	
func _abrir_configuracoes() -> void:
	ControladorSom.tocar_sfx(ControladorSom.botoes)
	opcoes.emit()
	
func _solicitar_saida() -> void:
	ControladorSom.tocar_sfx(ControladorSom.botoes)
	Global.salvar_recordes()
	sair.emit()

func _foco_mudou(_node: Node) -> void:
	if _ignorar_mudanca:
		_ignorar_mudanca = false
		return
	
	ControladorSom.tocar_sfx(ControladorSom.navegacao)

func focar_botao() -> void:
	botao_iniciar.grab_focus()
