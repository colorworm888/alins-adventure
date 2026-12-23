extends Node

const JUMP: AudioStreamWAV = preload("res://sounds/jump.wav")
const STOMP: AudioStreamWAV = preload("res://sounds/stomp.wav")
const HURT: AudioStreamWAV = preload("res://sounds/hurt.wav")
const GAMEOVER: AudioStreamWAV = preload("res://sounds/gameover.wav")
const COIN: AudioStreamWAV = preload("res://sounds/coin.wav")
const HEAL: AudioStreamWAV = preload("res://sounds/heal.wav")
const RANK: AudioStreamWAV = preload("res://sounds/rank.wav")
const SHIELD: AudioStreamWAV = preload("res://sounds/shield.wav")
const SHIELD_BREAK: AudioStreamWAV = preload("res://sounds/shield_break.wav")
const WOLF: AudioStreamWAV = preload("res://sounds/wolf.wav")
const VICTORY: AudioStreamWAV = preload("res://sounds/victory.wav")
const TIGER: AudioStreamWAV = preload("res://sounds/tiger.wav")
const LEOPARD: AudioStreamWAV = preload("res://sounds/leopard.wav")
const LAVA: AudioStreamWAV = preload("res://sounds/lava.wav")
const SLIDE: AudioStreamWAV = preload("res://sounds/slide.wav")   # 冰滑鼠滑行咻声
const LAND: AudioStreamWAV = preload("res://sounds/land.wav")     # 熔岩弹落地噗声
# 第五~十一关 Boss 登场音效
const ANACONDA: AudioStreamWAV = preload("res://sounds/anaconda.wav")
const YETI: AudioStreamWAV = preload("res://sounds/yeti.wav")
const EMPEROR: AudioStreamWAV = preload("res://sounds/emperor.wav")
const SANDWORM: AudioStreamWAV = preload("res://sounds/sandworm.wav")
const CATFISH: AudioStreamWAV = preload("res://sounds/catfish.wav")
const KRAKEN: AudioStreamWAV = preload("res://sounds/kraken.wav")
const ALIEN: AudioStreamWAV = preload("res://sounds/alien.wav")
# 第五~十一关普通敌人动作音效
const FROG: AudioStreamWAV = preload("res://sounds/frog.wav")
const SNOWBALL: AudioStreamWAV = preload("res://sounds/snowball.wav")
const PENGUIN: AudioStreamWAV = preload("res://sounds/penguin.wav")
const SCORPION: AudioStreamWAV = preload("res://sounds/scorpion.wav")
const FISH: AudioStreamWAV = preload("res://sounds/fish.wav")
const JELLY: AudioStreamWAV = preload("res://sounds/jelly.wav")
const METEOR: AudioStreamWAV = preload("res://sounds/meteor.wav")
# 昆虫王国（第十一关）音效
const LADYBUG: AudioStreamWAV = preload("res://sounds/ladybug.wav")
const BEETLE: AudioStreamWAV = preload("res://sounds/beetle.wav")
# 第十二~十四关（糖果王国/云端天空城/梦境星河）音效
const GUMMY: AudioStreamWAV = preload("res://sounds/gummy.wav")
const CAKE: AudioStreamWAV = preload("res://sounds/cake.wav")
const CLOUD: AudioStreamWAV = preload("res://sounds/cloud.wav")
const THUNDER: AudioStreamWAV = preload("res://sounds/thunder.wav")
const STAR: AudioStreamWAV = preload("res://sounds/star.wav")
const MOON: AudioStreamWAV = preload("res://sounds/moon.wav")
# 可玩性：磁铁道具 / 狂热状态
const MAGNET: AudioStreamWAV = preload("res://sounds/magnet.wav")
const FEVER: AudioStreamWAV = preload("res://sounds/fever.wav")
# 飞船内部（最终关）音效
const DRONE: AudioStreamWAV = preload("res://sounds/drone.wav")
const AICORE: AudioStreamWAV = preload("res://sounds/aicore.wav")
const ENDING_CHIME: AudioStreamWAV = preload("res://sounds/ending_chime.wav")

func _ready() -> void:
	add_to_group("audio_manager")

func play_jump() -> void:
	_play(JUMP, -6.0)

func play_stomp(combo: int) -> void:
	# 连击越高音调越高（音量越大）
	_play(STOMP, -4.0 + mini(combo - 1, 8) * 1.0)

func play_hurt() -> void:
	_play(HURT, -3.0)

func play_gameover() -> void:
	_play(GAMEOVER, -4.0)

func play_coin() -> void:
	_play(COIN, -4.0)

func play_heal() -> void:
	_play(HEAL, -4.0)

func play_rank() -> void:
	_play(RANK, -4.0)

func play_shield() -> void:
	_play(SHIELD, -4.0)

func play_shield_break() -> void:
	_play(SHIELD_BREAK, -4.0)

func play_wolf() -> void:
	_play(WOLF, -3.0)

func play_victory() -> void:
	_play(VICTORY, -3.0)

func play_tiger() -> void:
	_play(TIGER, -3.0)

func play_leopard() -> void:
	_play(LEOPARD, -3.0)

func play_lava() -> void:
	_play(LAVA, -3.0)

func play_slide() -> void:
	_play(SLIDE, -9.0)

func play_land() -> void:
	_play(LAND, -7.0)

# 第五~十一关 Boss 登场音效
func play_anaconda() -> void:
	_play(ANACONDA, -3.0)
func play_yeti() -> void:
	_play(YETI, -3.0)
func play_emperor() -> void:
	_play(EMPEROR, -3.0)
func play_sandworm() -> void:
	_play(SANDWORM, -3.0)
func play_catfish() -> void:
	_play(CATFISH, -3.0)
func play_kraken() -> void:
	_play(KRAKEN, -3.0)
func play_alien() -> void:
	_play(ALIEN, -3.0)

# 第五~十一关普通敌人动作音效（音量低，避免刷屏）
func play_frog() -> void:
	_play(FROG, -10.0)
func play_snowball() -> void:
	_play(SNOWBALL, -10.0)
func play_penguin() -> void:
	_play(PENGUIN, -10.0)
func play_scorpion() -> void:
	_play(SCORPION, -10.0)
func play_fish() -> void:
	_play(FISH, -10.0)
func play_jelly() -> void:
	_play(JELLY, -10.0)
func play_meteor() -> void:
	_play(METEOR, -10.0)

# 昆虫王国（第十一关）音效
func play_ladybug() -> void:
	_play(LADYBUG, -10.0)
func play_beetle() -> void:
	_play(BEETLE, -3.0)

# 第十二~十四关：糖果王国/云端天空城/梦境星河
func play_gummy() -> void:
	_play(GUMMY, -10.0)
func play_cake() -> void:
	_play(CAKE, -3.0)
func play_cloud() -> void:
	_play(CLOUD, -10.0)
func play_thunder() -> void:
	_play(THUNDER, -3.0)
func play_star() -> void:
	_play(STAR, -10.0)
func play_moon() -> void:
	_play(MOON, -3.0)
# 可玩性：磁铁 / 狂热
func play_magnet() -> void:
	_play(MAGNET, -4.0)
func play_fever() -> void:
	_play(FEVER, -3.0)

# 飞船内部（最终关）音效
func play_drone() -> void:
	_play(DRONE, -11.0)
func play_aicore() -> void:
	_play(AICORE, -3.0)
func play_ending_chime() -> void:
	_play(ENDING_CHIME, -4.0)

func _play(stream: AudioStream, volume_db: float) -> void:
	var player := AudioStreamPlayer.new()
	player.stream = stream
	player.volume_db = volume_db
	add_child(player)
	player.play()
	player.finished.connect(player.queue_free)

# 便捷静态入口：从场景树中查找管理器
static func sfx() -> Node:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		return null
	return tree.get_first_node_in_group("audio_manager")
