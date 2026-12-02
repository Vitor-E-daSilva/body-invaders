class_name Barreiras
extends Node2D

@export var cena_escudo: PackedScene = preload("res://entidades/escudo.tscn")
@export var quantidade: int = 3
@export var altura_y: float = 225.0
@export var distancia_entre_barreiras: float = 85.0


func _ready() -> void:
	spawn_barreiras()


func spawn_barreiras() -> void:
	for filho in get_children():
		filho.queue_free()

	if cena_escudo == null or quantidade <= 0:
		return

	# Garante que o nó Barreiras fica na origem da fase
	global_position = Vector2.ZERO

	# Encontra o centro real da fase pela posição do Jogador (ou metade da largura visível)
	var centro_x: float = get_viewport().get_visible_rect().size.x / 2.0
	var jogador: Node2D = get_parent().get_node_or_null("Jogador")
	if jogador != null:
		centro_x = jogador.position.x
	# Distribui todas as barreiras perfeitamente centralizadas em torno do centro_x
	var largura_total: float = distancia_entre_barreiras * float(quantidade - 1)
	var inicio_x: float = (largura_total / 2.0) - centro_x 

	for i in range(quantidade):
		var barreira: Node2D = cena_escudo.instantiate()
		add_child(barreira)
		barreira.position = Vector2(inicio_x + (distancia_entre_barreiras * i), altura_y)
