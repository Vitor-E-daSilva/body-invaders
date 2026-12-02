extends CanvasLayer

@onready var container_vida: HBoxContainer = $Control/HUD/MarginContainer2/ContainerVida
@onready var label_pontuacao: Label = $Control/HUD/MarginContainer/LabelPontos

var _vida_atual: int = 3

func _ready() -> void:
	Global.vida_mudou.connect(_atualizar_vida)
	_atualizar_vida(_vida_atual)

func _atualizar_vida(quantia: int) -> void:
	_vida_atual = quantia
	var vida1 = container_vida.get_child(0)
	var vida2 = container_vida.get_child(1)
	var vida3 = container_vida.get_child(2)
	vida1.visible = _vida_atual >= 1
	vida2.visible = _vida_atual >= 2
	vida3.visible = _vida_atual >= 3
