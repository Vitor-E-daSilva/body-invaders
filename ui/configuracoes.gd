extends Node2D

signal voltar

@onready var vol_musica: HSlider = $CanvasLayer/Control/VolumeMusica/ContainerVolume/Volume
@onready var valor_musica: Label = $CanvasLayer/Control/VolumeMusica/ContainerValor/Valor
@onready var vol_som: HSlider = $CanvasLayer/Control/VolumeSom/ContainerVolume/Volume
@onready var valor_som: Label = $CanvasLayer/Control/VolumeSom/ContainerValor/Valor 
@onready var sair: Button = $CanvasLayer/Control/ContainerBotao/Voltar

var _vol_atual_musica: float = 100
var _vol_atual_som: float = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.config_musica_mudou.connect(_atualizar_volume_musica)
	Global.config_som_mudou.connect(_atualizar_volume_som)
	vol_musica.value_changed.connect(_alterar_volume_musica)
	vol_som.value_changed.connect(_alterar_volume_som)
	sair.pressed.connect(_sair)
	sair.grab_focus()
	_atualizar_volume_musica(Global.get_config_musica())
	_atualizar_volume_som(Global.get_config_som())
	

func _atualizar_volume_musica(quantidade: float) -> void:
	_vol_atual_musica = quantidade
	valor_musica.text = str(_vol_atual_musica*100)
	if vol_musica.value != _vol_atual_musica:
		vol_musica.value = _vol_atual_musica

func _atualizar_volume_som(quantidade: float)-> void:
	_vol_atual_som = quantidade
	valor_som.text = str(_vol_atual_som*100)
	vol_som.value = _vol_atual_som

func _alterar_volume_musica(_bool: bool) -> void:
	Global.mudar_vol_musica(vol_musica.value)
	ControladorSom.alterar_volume("Musica", _vol_atual_musica)

func _alterar_volume_som(_bool: bool) -> void:
	Global.mudar_vol_som(vol_som.value)
	ControladorSom.alterar_volume("SFX",_vol_atual_som)
	
func _sair() -> void:
	Global.salvar_recordes()
	voltar.emit()
	queue_free()
