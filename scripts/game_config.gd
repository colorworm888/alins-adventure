extends Node

## 全局游戏配置：难度选择 + 起始关卡（跨场景传递）
## 三档难度：0 简单（原儿童友好）、1 普通、2 困难
## 每档定义速度/刷怪/血量/生命/无敌时间等倍率或绝对值

const DIFFICULTIES: Array = [
	{
		"name": "简单", "enemy_speed": 1.0, "spawn_base": 1.9, "spawn_min": 1.2,
		"spawn_decay": 0.012, "boss_hp": 3, "wolf_hp": 2, "player_health": 3,
		"invincible": 1.8, "coins_per_heart": 3, "enemies_per_shield": 12, "enemies_per_wolf": 25,
	},
	{
		"name": "普通", "enemy_speed": 1.18, "spawn_base": 1.6, "spawn_min": 0.95,
		"spawn_decay": 0.016, "boss_hp": 4, "wolf_hp": 2, "player_health": 3,
		"invincible": 1.3, "coins_per_heart": 4, "enemies_per_shield": 15, "enemies_per_wolf": 25,
	},
	{
		"name": "困难", "enemy_speed": 1.4, "spawn_base": 1.3, "spawn_min": 0.75,
		"spawn_decay": 0.02, "boss_hp": 5, "wolf_hp": 3, "player_health": 2,
		"invincible": 0.9, "coins_per_heart": 5, "enemies_per_shield": 18, "enemies_per_wolf": 22,
	},
]

const LEVEL_NAMES: Array[String] = [
	"草原", "森林", "雪原", "火山", "雨林", "雪山", "南极", "沙漠", "湖泊", "海洋", "昆虫王国",
	"糖果王国", "云端天空城", "梦境星河", "太空", "飞船内部",
]

const LEVEL_EMOJIS: Array[String] = [
	"🌿", "🌲", "❄️", "🌋", "🌴", "🏔", "🐧", "🏜", "🏞", "🌊", "🐞",
	"🍭", "☁️", "🌌", "🚀", "🛸",
]

var difficulty: int = 0     # 0 简单 / 1 普通 / 2 困难
var start_level: int = 0    # 起始关卡索引 0~15
var final_score: int = 0    # 通关分数（传给剧终彩蛋）
var final_combo: int = 0    # 通关最高连击（传给剧终彩蛋）

func config() -> Dictionary:
	var cfg: Dictionary = DIFFICULTIES[clampi(difficulty, 0, DIFFICULTIES.size() - 1)].duplicate()
	cfg["name"] = I18n.t(str(cfg["name"]))
	return cfg

func level_name(index: int) -> String:
	if index >= 0 and index < LEVEL_NAMES.size():
		return I18n.t(LEVEL_NAMES[index])
	return I18n.t("关卡")

func level_emoji(index: int) -> String:
	if index >= 0 and index < LEVEL_EMOJIS.size():
		return LEVEL_EMOJIS[index]
	return "⭐"

func level_count() -> int:
	return LEVEL_NAMES.size()