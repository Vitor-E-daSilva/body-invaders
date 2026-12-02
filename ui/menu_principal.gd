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


func _solicitar_inicio() -> void:
	iniciar.emit()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
