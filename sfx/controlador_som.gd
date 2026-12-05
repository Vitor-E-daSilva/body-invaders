extends Node2D

const MAXIMO_CANAIS = 10
const MENOR_TEMPO_TROCA_MS = 30

@export_group("Sons")
@export var menu: AudioStream = AudioStream.new()
@export var fase: AudioStream = AudioStream.new()
@export var	dano_jogador: AudioStream = AudioStream.new()
@export var	morte_inimigo:AudioStream = AudioStream.new()
@export var	respawn_jogador: AudioStream = AudioStream.new()
@export var	disparo_jogador: AudioStream = AudioStream.new()
@export var	disparo_inimigo: AudioStream = AudioStream.new()
@export var	ultima_vida: AudioStream = AudioStream.new()
@export var	morte_jogador: AudioStream = AudioStream.new()
@export var	botoes: AudioStream = AudioStream.new()
@export var barreira: AudioStream = AudioStream.new()
@export var inimigo_bonus: AudioStream = AudioStream.new()
@export var navegacao: AudioStream = AudioStream.new()
@export var vitoria:AudioStream = AudioStream.new()

var _opcoes: Array[AudioStreamPlayer] = []
var _indices_bus: Dictionary = {}
var _music_player: AudioStreamPlayer
var _bonus_player: AudioStreamPlayer
var _ui_player: AudioStreamPlayer
var _player: AudioStreamPlayer
var _ultimo_tocado_ms: Dictionary = {}
var _escala_pitch: Array[float] = [0.5, 1.0, 1.5]
 
# Popula _opcoes com canais de audio para tocar os sons
func _ready() -> void:
	for i in range(10):
		_player = AudioStreamPlayer.new()
		_player.bus = "SFX"
		add_child(_player)
		_opcoes.append(_player)
	_indices_bus["Master"] = AudioServer.get_bus_index("Master")
	_indices_bus["SFX"] = AudioServer.get_bus_index("SFX")
	_indices_bus["Musica"] = AudioServer.get_bus_index("Musica")
	
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Musica"
	_bonus_player = AudioStreamPlayer.new()
	_bonus_player.bus = "Musica"
	_music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	_ui_player = AudioStreamPlayer.new()
	_ui_player.bus = "SFX"
	_ui_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_music_player)
	add_child(_ui_player)
	add_child(_bonus_player)
	
func alterar_volume(bus: String, valor: float) -> void:
	var index = _indices_bus.get(bus, -1)
	if index == -1:
		return
	
	var ajuste = clamp(valor, 0.0, 1.0)
	var mutado = ajuste <= 0.001
	AudioServer.set_bus_mute(index, mutado)
	if not mutado:
		AudioServer.set_bus_volume_db(index, linear_to_db(ajuste))

func tocar_sfx(som: AudioStream) -> void:
	if som == null:
		return
	
	# Impede o mesmo som de disparar várias vezes 
	var momento = Time.get_ticks_msec()
	if momento - _ultimo_tocado_ms.get(som, 0) < MENOR_TEMPO_TROCA_MS:
		return
	_ultimo_tocado_ms[som] = momento
	
	var player_escolhido = _escolher_player()
	player_escolhido.stream = som
	player_escolhido.pitch_scale = _escala_pitch.pick_random()
	player_escolhido.play()

func tocar_ui(som: AudioStream) -> void:
	if som == null:
		return
	
	# Impede o mesmo som de disparar várias vezes 
	var momento = Time.get_ticks_msec()
	if momento - _ultimo_tocado_ms.get(som, 0) < MENOR_TEMPO_TROCA_MS:
		return
	_ultimo_tocado_ms[som] = momento
	
	var player_escolhido = _ui_player
	player_escolhido.stream = som
	player_escolhido.pitch_scale = _escala_pitch.pick_random()
	player_escolhido.play()

func tocar_musica(som: AudioStream):
	if som == null:
		return

	_music_player.stop()
	_music_player.stream = som
	_music_player.play()

func tocar_bonus(som: AudioStream):
	if som == null:
		return
	_bonus_player.stop()
	_bonus_player.stream = som
	_bonus_player.play()

func parar_bonus() -> void:
	_bonus_player.stop()
	
func _escolher_player() -> AudioStreamPlayer:
	var player_anciao = _opcoes[0]
	var posicao_max = -1
	
	for player in _opcoes:
		if not player.playing:
			return player
		if player.get_playback_position() > posicao_max:
			posicao_max = player.get_playback_position()
			player_anciao = player

	player_anciao.stop()
	return player_anciao
