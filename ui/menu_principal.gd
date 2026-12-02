extends Node2D

signal iniciar
signal opcoes
signal sair

@onready var botao_iniciar: Button = $CanvasLayer/Control/CenterContainer/VBoxContainer/MarginContainer/ButtonIniciar
@onready var botao_config: Button = $CanvasLayer/Control/CenterContainer/VBoxContainer/MarginContainer2/ButtonConfig
@onready var botao_sair: Button = $CanvasLayer/Control/CenterContainer/VBoxContainer/MarginContainer3/ButtonSair

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	botao_iniciar.grab_focus()
	botao_iniciar.pressed.connect(_solicitar_inicio)
	botao_config.pressed.connect(_abrir_configuracoes)
	botao_sair.pressed.connect(_solicitar_saida)

func _solicitar_inicio() -> void:
	iniciar.emit()

func _abrir_configuracoes() -> void:
	opcoes.emit()
	

func _solicitar_saida() -> void:
	sair.emit()
