class_name Escudo
extends Area2D

@export var vida_max: int = 10

@onready var sprite: Sprite2D = $SpriteEscudo
@onready var hitbox: CollisionShape2D = $CollisionShape2D

var _vida: int


func _ready() -> void:
	_vida = vida_max
	monitoring = true
	monitorable = true
	area_entered.connect(_ao_entrar_area)


func tomar_dano(quantia: int) -> void:
	_vida -= quantia
	ControladorSom.tocar_sfx(ControladorSom.barreira)
	if _vida > 0:
		_atualizar_visual()
	else:
		_destruir()


func _ao_entrar_area(area: Area2D) -> void:
	if area is InimigoBase:
		_destruir()


func _atualizar_visual() -> void:
	var tween: Tween = create_tween()
	sprite.modulate = Color(2.0, 2.0, 2.0, sprite.modulate.a)
	var nova_opacidade: float = float(_vida) / float(vida_max)
	tween.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0, nova_opacidade), 0.1)


func _destruir() -> void:
	hitbox.set_deferred("disabled", true)
	queue_free()
