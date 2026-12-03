extends Node2D

signal sair

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ataque"):
		Global.salvar_recordes()
		sair.emit()
