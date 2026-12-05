extends Node2D

signal sair

@onready var timer: Timer = $TimerSaida
@onready var label: Label = $CanvasLayer/Control/MarginContainer/Label

var _pode_sair: bool = false

func _ready() -> void:
	label.visible = false
	timer.timeout.connect(_liberar)
	timer.start()	

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ataque"):
		_sair()

func _sair() -> void:
	if not _pode_sair:
		return
	Global.salvar_recordes()
	sair.emit()
	
func _liberar() -> void:
	label.visible = true
	_pode_sair = true
	timer.stop()
