extends Node

## 背景音乐管理器：循环播放，支持淡入淡出切曲
## 通过组 "bgm_manager" 查找，不依赖 autoload

const GRASSLAND: AudioStreamWAV = preload("res://sounds/bgm_grassland.wav")
const FOREST: AudioStreamWAV = preload("res://sounds/bgm_forest.wav")
const SNOWFIELD: AudioStreamWAV = preload("res://sounds/bgm_snowfield.wav")
const VOLCANO: AudioStreamWAV = preload("res://sounds/bgm_volcano.wav")
const RAINFOREST: AudioStreamWAV = preload("res://sounds/bgm_rainforest.wav")
const SNOWMOUNTAIN: AudioStreamWAV = preload("res://sounds/bgm_snowmountain.wav")
const ANTARCTICA: AudioStreamWAV = preload("res://sounds/bgm_antarctica.wav")
const DESERT: AudioStreamWAV = preload("res://sounds/bgm_desert.wav")
const LAKE: AudioStreamWAV = preload("res://sounds/bgm_lake.wav")
const OCEAN: AudioStreamWAV = preload("res://sounds/bgm_ocean.wav")
const SPACE: AudioStreamWAV = preload("res://sounds/bgm_space.wav")
const INSECT: AudioStreamWAV = preload("res://sounds/bgm_insect.wav")
const CANDY: AudioStreamWAV = preload("res://sounds/bgm_candy.wav")
const SKYCITY: AudioStreamWAV = preload("res://sounds/bgm_skycity.wav")
const DREAM: AudioStreamWAV = preload("res://sounds/bgm_dream.wav")
const INTRO: AudioStreamWAV = preload("res://sounds/bgm_intro.wav")
const CYBER: AudioStreamWAV = preload("res://sounds/bgm_cyber.wav")
const ENDING: AudioStreamWAV = preload("res://sounds/bgm_ending.wav")

const TRACKS := {
	"grassland": GRASSLAND,
	"forest": FOREST,
	"snowfield": SNOWFIELD,
	"volcano": VOLCANO,
	"rainforest": RAINFOREST,
	"snowmountain": SNOWMOUNTAIN,
	"antarctica": ANTARCTICA,
	"desert": DESERT,
	"lake": LAKE,
	"ocean": OCEAN,
	"space": SPACE,
	"insect": INSECT,
	"candy": CANDY,
	"skycity": SKYCITY,
	"dream": DREAM,
	"intro": INTRO,
	"cyber": CYBER,
	"ending": ENDING,
}

var _player: AudioStreamPlayer = null
var _current: String = ""
var _fade_tween: Tween = null

func _ready() -> void:
	add_to_group("bgm_manager")
	_player = AudioStreamPlayer.new()
	_player.volume_db = -12.0
	add_child(_player)

func play(track_name: String, fade: float = 0.8) -> void:
	if not TRACKS.has(track_name):
		return
	if _current == track_name and _player.playing:
		return
	_current = track_name
	var stream: AudioStream = TRACKS[track_name]
	if _fade_tween != null and _fade_tween.is_valid():
		_fade_tween.kill()
	if not _player.playing:
		# 首次播放：直接淡入
		_player.stream = stream
		_player.volume_db = -30.0
		_player.play()
		_fade_tween = create_tween()
		_fade_tween.tween_property(_player, "volume_db", -12.0, fade)
	else:
		# 切曲：淡出 → 换曲 → 淡入
		_fade_tween = create_tween()
		_fade_tween.tween_property(_player, "volume_db", -40.0, fade * 0.5)
		_fade_tween.tween_callback(func():
			_player.stream = stream
			_player.play()
		)
		_fade_tween.tween_property(_player, "volume_db", -12.0, fade * 0.5)

func stop(fade: float = 0.5) -> void:
	if _player == null or not _player.playing:
		return
	if _fade_tween != null and _fade_tween.is_valid():
		_fade_tween.kill()
	_fade_tween = create_tween()
	_fade_tween.tween_property(_player, "volume_db", -40.0, fade)
	_fade_tween.tween_callback(_player.stop)
	_current = ""

static func sfx() -> Node:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		return null
	return tree.get_first_node_in_group("bgm_manager")
