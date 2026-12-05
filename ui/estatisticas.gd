extends Node2D

signal voltar

@onready var pontuacao: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/MaiorPontuacao
@onready var inimigos: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/InimigosMortes
@onready var bonus: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/InimigosBMortes
@onready var ondas: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/OndasDerrrotadas
@onready var niveis: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/NiveisConcluidos
@onready var projeteis: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/ProjteisDestruidos
@onready var mortes: Label = $CanvasLayer/Control/ConteinerEstat/VBoxContainer/Mortes
@onready var botao_sair: Button = $CanvasLayer/Control/ContainerBotao/BotaoSair

func _ready() -> void:
	botao_sair.grab_focus()
	botao_sair.pressed.connect(_sair)
	_atualizar_estatisticas()

func _atualizar_estatisticas() -> void:
	pontuacao.text = str("Maior Pontuação: ", Global.get_maior_pontuacao())
	inimigos.text = str("Inimigos Derrotados: ", Global.get_inimigos_derrotados())
	bonus.text = str("Inimigos Bônus Derrotados: ", Global.get_inimigos_bonus_derrotados())
	ondas.text = str("Ondas Derrotadas: ", Global.get_ondas_derrotadas())
	niveis.text = str("Níveis Concluidos: ", Global.get_niveis_concluidos())
	projeteis.text = str("Projéteis Destruidos: ", Global.get_projeteis_destruidos())
	mortes.text = str("Derrotas: ", Global.get_mortes())

func _sair() -> void:
	voltar.emit() 
	queue_free()
