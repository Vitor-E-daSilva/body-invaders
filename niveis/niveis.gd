extends Node2D

signal vitoria
signal derrota

@export var niveis: Array[PackedScene]
@export var sprite_vida: Image

@onready var nivel: Node = $"Nivel"
@onready var ui: Node2D = $"ui"

var _nivel_atual: int = 1
var _nivel_ativo: Node = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_iniciar_nivel()

func _iniciar_nivel() -> void:
	if is_instance_valid(_nivel_ativo):
		nivel.remove_child(_nivel_ativo)
		_nivel_ativo.queue_free()
		
	var nivel_escohido = _escolher_nivel()
	_nivel_ativo = nivel_escohido.instantiate()
	nivel.add_child(_nivel_ativo)
	
	_nivel_ativo.nivel_concluido.connect(_nivel_concluido)
	_nivel_ativo.nivel_falho.connect(_derrota)
	_nivel_ativo.nivel_pausado.connect(_pausar)
	
func _escolher_nivel() -> PackedScene:
	return niveis[_nivel_atual - 1]

func _nivel_concluido() -> void:
	_nivel_atual += 1
	if _nivel_atual > niveis.size():
		vitoria.emit()
	else:
		_iniciar_nivel()

func _derrota() -> void:
	pass
	
func _pausar() -> void:
	pass
