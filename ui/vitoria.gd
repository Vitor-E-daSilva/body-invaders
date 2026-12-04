extends Node2D

signal sair

@onready var vitoria: AnimatedSprite2D = $Creditos/AnimatedSprite2D

func _ready() -> void:
	vitoria.play("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ataque"):
		sair.emit()
