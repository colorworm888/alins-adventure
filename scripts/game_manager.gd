extends Node2D

const ENDING_SCENE = preload("res://scenes/ending.tscn")
const LEVEL_TRANSITION_SCRIPT = preload("res://scripts/level_transition.gd")
const PAUSE_PANEL_SCRIPT = preload("res://scripts/pause_panel.gd")
const ENEMY_SCENE = preload("res://scenes/enemy.tscn")
const COIN_SCENE = preload("res://scenes/coin.tscn")
const SHIELD_SCENE = preload("res://scenes/shield.tscn")
const WOLF_SCENE = preload("res://scenes/wolf.tscn")
const ALPHA_WOLF_SCENE = preload("res://scenes/alpha_wolf.tscn")
const TIGER_SCENE = preload("res://scenes/tiger.tscn")
const SNOW_LEOPARD_SCENE = preload("res://scenes/snow_leopard.tscn")
const LAVA_TYRANT_SCENE = preload("res://scenes/lava_tyrant.tscn")
const ICE_SKATER_SCENE = preload("res://scenes/ice_skater.tscn")   # 雪原差异化敌人：冰面滑行的冰滑鼠
const LAVA_BLOB_SCENE = preload("res://scenes/lava_blob.tscn")     # 火山差异化敌人：喷发弹跳的熔岩弹
# 第五~十一关 Boss 场景
const ANACONDA_SCENE = preload("res://scenes/anaconda.tscn")
const YETI_SCENE = preload("res://scenes/yeti.tscn")
const EMPEROR_SCENE = preload("res://scenes/emperor.tscn")
const SANDWORM_SCENE = preload("res://scenes/sandworm.tscn")
const CATFISH_SCENE = preload("res://scenes/catfish.tscn")
const KRAKEN_SCENE = preload("res://scenes/kraken.tscn")
const ALIEN_SCENE = preload("res://scenes/alien.tscn")
const BEETLE_KING_SCENE = preload("res://scenes/beetle_king.tscn")  # 第十一关（昆虫王国）最终 Boss
# 第十二~十四关（糖果王国/云端天空城/梦境星河）Boss
const CAKE_QUEEN_SCENE = preload("res://scenes/cake_queen.tscn")
const THUNDER_KING_SCENE = preload("res://scenes/thunder_king.tscn")
const MOON_GUARDIAN_SCENE = preload("res://scenes/moon_guardian.tscn")
# 飞船内部（最终关）Boss 与小怪
const AI_CORE_SCENE = preload("res://scenes/ai_core.tscn")
const MOB_DRONE_SCENE = preload("res://scenes/mob_drone.tscn")
const MAGNET_SCENE = preload("res://scenes/magnet.tscn")   # 可玩性：磁铁道具
# 第五~十一关普通敌人场景
const MOB_FROG_SCENE = preload("res://scenes/mob_frog.tscn")
const MOB_SNOWBALL_SCENE = preload("res://scenes/mob_snowball.tscn")
const MOB_PENGUIN_SCENE = preload("res://scenes/mob_penguin.tscn")
const MOB_SCORPION_SCENE = preload("res://scenes/mob_scorpion.tscn")
const MOB_FISH_SCENE = preload("res://scenes/mob_fish.tscn")
const MOB_JELLY_SCENE = preload("res://scenes/mob_jelly.tscn")
const MOB_METEOR_SCENE = preload("res://scenes/mob_meteor.tscn")
const MOB_LADYBUG_SCENE = preload("res://scenes/mob_ladybug.tscn")  # 第十一关（昆虫王国）普通敌人
# 第十二~十四关普通敌人
const MOB_GUMMY_SCENE = preload("res://scenes/mob_gummy.tscn")
const MOB_CLOUD_SCENE = preload("res://scenes/mob_cloud.tscn")
const MOB_STAR_SCENE = preload("res://scenes/mob_star.tscn")
const COINS_PER_HEART: int = 3
const ENEMIES_PER_SHIELD: int = 12   # 每 12 个敌人出现一次护盾奖励（儿童友好）
const ENEMIES_PER_WOLF: int = 25     # 每 25 个敌人出现一只小狼 Boss
const WOLVES_PER_LEVEL: int = 3      # 每关第 3 只小狼位置换成该关最终大 Boss
const ATTEMPTS_PER_LEVEL: int = 3    # 每关 3 次机会，用尽才游戏结束从头开始

## 十六关配置：主题 / BGM / 专属小怪 / 最终 Boss / 提示文案 / 配色 / 通关台词
## 顺序：草原→森林→雪原→火山→雨林→雪山→南极→沙漠→湖泊→海洋→昆虫王国→糖果王国→云端天空城→梦境星河→太空→飞船内部
var LEVELS: Array = [
	{
		"theme": "grassland", "bgm": "grassland",
		"boss_scene": ALPHA_WOLF_SCENE, "boss_sfx": "wolf",
		"boss_y": Vector2(410.0, 445.0),
		"boss_banner": "👑 狼王降临！击败它进入森林！", "boss_banner_color": Color(1.0, 0.8, 0.25),
		"ground_color": Color(0.36, 0.68, 0.32), "hint_color": Color(1.0, 1.0, 1.0),
		"hint": "草原关：← → 移动 · ↑/空格 跳跃 · 踩蓝方块得分 · 3金币加血 · 每12敌出护盾 · 第3只小狼换成狼王Boss，击败后进入温寒带森林",
		"enter_banner": "🌿 第一关：草原！", "enter_banner_color": Color(0.6, 0.95, 0.65),
		"clear_title": "🎉 第一关通关！", "clear_sub": "草原的狼王已被击败，下一站：温寒带森林",
		"clear_restart": "按 空格 / 回车 进入第二关 · 按 R 从头再玩",
	},
	{
		"theme": "forest", "bgm": "forest",
		"boss_scene": TIGER_SCENE, "boss_sfx": "tiger",
		"boss_y": Vector2(385.0, 415.0),
		"boss_banner": "🐯 森林之王老虎降临！击败它进入雪原！", "boss_banner_color": Color(1.0, 0.65, 0.2),
		"ground_color": Color(0.82, 0.88, 0.92), "hint_color": Color(0.15, 0.25, 0.32),
		"hint": "温寒带森林：击败狼王后来到这里 · 第3只小狼换成森林之王老虎Boss，击败后进入冰封雪原",
		"enter_banner": "🌲 第二关：温寒带森林！", "enter_banner_color": Color(0.6, 0.9, 0.8),
		"clear_title": "🎉 第二关通关！", "clear_sub": "森林之王老虎已被击败，下一站：冰封雪原",
		"clear_restart": "按 空格 / 回车 进入第三关 · 按 R 从头再玩",
	},
	{
		"theme": "snowfield", "bgm": "snowfield",
		"mob_scene": ICE_SKATER_SCENE, "mob_airborne": false, "mob_label": "冰滑鼠",
		"boss_scene": SNOW_LEOPARD_SCENE, "boss_sfx": "leopard",
		"boss_y": Vector2(385.0, 415.0),
		"boss_banner": "❄️ 雪原霸主雪豹降临！击败它进入火山！", "boss_banner_color": Color(0.55, 0.9, 1.0),
		"ground_color": Color(0.82, 0.9, 0.96), "hint_color": Color(0.12, 0.22, 0.34),
		"hint": "冰封雪原：冰滑鼠会在冰面上忽快忽慢地滑行 · 踩它得15分 · 第3只小狼换成雪豹王Boss，击败后进入火山",
		"enter_banner": "❄️ 第三关：冰封雪原！", "enter_banner_color": Color(0.65, 0.9, 1.0),
		"clear_title": "🎉 第三关通关！", "clear_sub": "雪原霸主雪豹已被击败，下一站：炽热火山",
		"clear_restart": "按 空格 / 回车 进入第四关 · 按 R 从头再玩",
	},
	{
		"theme": "volcano", "bgm": "volcano",
		"mob_scene": LAVA_BLOB_SCENE, "mob_airborne": false, "mob_label": "熔岩弹",
		"boss_scene": LAVA_TYRANT_SCENE, "boss_sfx": "lava",
		"boss_y": Vector2(370.0, 400.0),
		"boss_banner": "🌋 熔岩霸主降临！击败它进入热带雨林！", "boss_banner_color": Color(1.0, 0.45, 0.2),
		"ground_color": Color(0.22, 0.12, 0.11), "hint_color": Color(1.0, 0.9, 0.8),
		"hint": "炽热火山：熔岩弹会喷发弹跳、落地溅火星 · 踩它得15分 · 第3只小狼换成熔岩霸主Boss，击败后进入热带雨林",
		"enter_banner": "🌋 第四关：炽热火山！", "enter_banner_color": Color(1.0, 0.5, 0.3),
		"clear_title": "🎉 第四关通关！", "clear_sub": "熔岩霸主已被击败，下一站：热带雨林",
		"clear_restart": "按 空格 / 回车 进入第五关 · 按 R 从头再玩",
	},
	{
		"theme": "rainforest", "bgm": "rainforest",
		"mob_scene": MOB_FROG_SCENE, "mob_airborne": false, "mob_label": "箭毒蛙",
		"boss_scene": ANACONDA_SCENE, "boss_sfx": "anaconda",
		"boss_y": Vector2(385.0, 415.0),
		"boss_banner": "🐍 森蚺巨蟒降临！击败它进入雪山！", "boss_banner_color": Color(0.4, 0.95, 0.45),
		"ground_color": Color(0.20, 0.48, 0.24), "hint_color": Color(0.95, 1.0, 0.92),
		"hint": "热带雨林：箭毒蛙会弹跳前进、身带橙斑 · 踩它得15分 · 第3只小狼换成森蚺巨蟒Boss，击败后进入雪山",
		"enter_banner": "🌴 第五关：热带雨林！", "enter_banner_color": Color(0.5, 0.95, 0.55),
		"clear_title": "🎉 第五关通关！", "clear_sub": "森蚺巨蟒已被击败，下一站：雪山",
		"clear_restart": "按 空格 / 回车 进入第六关 · 按 R 从头再玩",
	},
	{
		"theme": "snowmountain", "bgm": "snowmountain",
		"mob_scene": MOB_SNOWBALL_SCENE, "mob_airborne": false, "mob_label": "雪球兽",
		"boss_scene": YETI_SCENE, "boss_sfx": "yeti",
		"boss_y": Vector2(380.0, 415.0),
		"boss_banner": "🏔 雪人怪降临！击败它进入南极洲！", "boss_banner_color": Color(0.65, 0.88, 1.0),
		"ground_color": Color(0.82, 0.90, 0.96), "hint_color": Color(0.12, 0.22, 0.36),
		"hint": "雪山：雪球兽会贴地滚落 · 踩它得15分 · 第3只小狼换成雪人怪Boss，击败后进入南极洲",
		"enter_banner": "🏔 第六关：雪山！", "enter_banner_color": Color(0.72, 0.9, 1.0),
		"clear_title": "🎉 第六关通关！", "clear_sub": "雪人怪已被击败，下一站：南极洲",
		"clear_restart": "按 空格 / 回车 进入第七关 · 按 R 从头再玩",
	},
	{
		"theme": "antarctica", "bgm": "antarctica",
		"mob_scene": MOB_PENGUIN_SCENE, "mob_airborne": false, "mob_label": "滑行企鹅",
		"boss_scene": EMPEROR_SCENE, "boss_sfx": "emperor",
		"boss_y": Vector2(385.0, 415.0),
		"boss_banner": "🐧 帝企鹅王降临！击败它进入沙漠！", "boss_banner_color": Color(0.6, 0.9, 1.0),
		"ground_color": Color(0.80, 0.90, 0.95), "hint_color": Color(0.12, 0.22, 0.36),
		"hint": "南极洲：滑行企鹅贴地摇摆滑行 · 踩它得15分 · 第3只小狼换成帝企鹅王Boss，击败后进入沙漠",
		"enter_banner": "🐧 第七关：南极洲！", "enter_banner_color": Color(0.65, 0.9, 1.0),
		"clear_title": "🎉 第七关通关！", "clear_sub": "帝企鹅王已被击败，下一站：沙漠",
		"clear_restart": "按 空格 / 回车 进入第八关 · 按 R 从头再玩",
	},
	{
		"theme": "desert", "bgm": "desert",
		"mob_scene": MOB_SCORPION_SCENE, "mob_airborne": false, "mob_label": "沙蝎",
		"boss_scene": SANDWORM_SCENE, "boss_sfx": "sandworm",
		"boss_y": Vector2(375.0, 415.0),
		"boss_banner": "🪱 沙虫降临！击败它进入湖泊！", "boss_banner_color": Color(0.95, 0.75, 0.3),
		"ground_color": Color(0.86, 0.68, 0.38), "hint_color": Color(0.25, 0.15, 0.08),
		"hint": "沙漠：沙蝎横行、尾巴高翘带毒针 · 踩它得15分 · 第3只小狼换成沙虫Boss，击败后进入湖泊",
		"enter_banner": "🏜 第八关：沙漠！", "enter_banner_color": Color(0.95, 0.78, 0.42),
		"clear_title": "🎉 第八关通关！", "clear_sub": "沙虫已被击败，下一站：湖泊",
		"clear_restart": "按 空格 / 回车 进入第九关 · 按 R 从头再玩",
	},
	{
		"theme": "lake", "bgm": "lake",
		"mob_scene": MOB_FISH_SCENE, "mob_airborne": false, "mob_label": "跳跳鱼",
		"boss_scene": CATFISH_SCENE, "boss_sfx": "catfish",
		"boss_y": Vector2(385.0, 415.0),
		"boss_banner": "🐟 湖中巨鲶降临！击败它进入海洋！", "boss_banner_color": Color(0.45, 0.9, 0.92),
		"ground_color": Color(0.32, 0.66, 0.68), "hint_color": Color(0.08, 0.22, 0.28),
		"hint": "湖泊：跳跳鱼跃出水面 · 踩它得15分 · 第3只小狼换成湖中巨鲶Boss，击败后进入海洋",
		"enter_banner": "🏞 第九关：湖泊！", "enter_banner_color": Color(0.5, 0.9, 0.88),
		"clear_title": "🎉 第九关通关！", "clear_sub": "湖中巨鲶已被击败，下一站：海洋",
		"clear_restart": "按 空格 / 回车 进入第十关 · 按 R 从头再玩",
	},
	{
		"theme": "ocean", "bgm": "ocean",
		"mob_scene": MOB_JELLY_SCENE, "mob_airborne": false, "mob_label": "水母",
		"boss_scene": KRAKEN_SCENE, "boss_sfx": "kraken",
		"boss_y": Vector2(385.0, 415.0),
		"boss_banner": "🐙 大王乌贼降临！击败它进入昆虫王国！", "boss_banner_color": Color(0.85, 0.45, 0.95),
		"ground_color": Color(0.20, 0.42, 0.48), "hint_color": Color(0.90, 0.98, 1.0),
		"hint": "海洋：水母半透明缓漂、伞盖脉动 · 踩它得15分 · 第3只小狼换成大王乌贼Boss，击败后进入昆虫王国",
		"enter_banner": "🌊 第十关：海洋！", "enter_banner_color": Color(0.45, 0.85, 1.0),
		"clear_title": "🎉 第十关通关！", "clear_sub": "大王乌贼已被击败，下一站：昆虫王国",
		"clear_restart": "按 空格 / 回车 进入第十一关 · 按 R 从头再玩",
	},
	{
		"theme": "insect", "bgm": "insect",
		"mob_scene": MOB_LADYBUG_SCENE, "mob_airborne": false, "mob_label": "七星瓢虫",
		"boss_scene": BEETLE_KING_SCENE, "boss_sfx": "beetle",
		"boss_y": Vector2(380.0, 415.0),
		"boss_banner": "🪲 独角仙王降临！击败它进入糖果王国！", "boss_banner_color": Color(1.0, 0.82, 0.28),
		"ground_color": Color(0.14, 0.38, 0.18), "hint_color": Color(1.0, 1.0, 0.85),
		"hint": "昆虫王国：微观草丛中的冒险！七星瓢虫贴地爬行 · 踩它得15分 · 第3只小狼换成独角仙王Boss，击败后进入糖果王国",
		"enter_banner": "🐞 第十一关：昆虫王国！", "enter_banner_color": Color(0.75, 0.95, 0.45),
		"clear_title": "🎉 第十一关通关！", "clear_sub": "独角仙王已被击败，下一站：糖果王国",
		"clear_restart": "按 空格 / 回车 进入第十二关 · 按 R 从头再玩",
	},
	{
		"theme": "candy", "bgm": "candy",
		"mob_scene": MOB_GUMMY_SCENE, "mob_airborne": false, "mob_label": "软糖熊",
		"boss_scene": CAKE_QUEEN_SCENE, "boss_sfx": "cake",
		"boss_y": Vector2(380.0, 415.0),
		"boss_banner": "🍰 蛋糕女王降临！击败它进入云端天空城！", "boss_banner_color": Color(1.0, 0.6, 0.75),
		"ground_color": Color(0.98, 0.72, 0.80), "hint_color": Color(0.45, 0.15, 0.28),
		"hint": "糖果王国：软糖熊 Q 弹小跳 · 踩它得15分 · 磁铁道具会吸来金币 · 连击10触发狂热得分翻倍 · 第3只小狼换成蛋糕女王Boss",
		"enter_banner": "🍭 第十二关：糖果王国！", "enter_banner_color": Color(1.0, 0.65, 0.8),
		"clear_title": "🎉 第十二关通关！", "clear_sub": "蛋糕女王已被击败，下一站：云端天空城",
		"clear_restart": "按 空格 / 回车 进入第十三关 · 按 R 从头再玩",
	},
	{
		"theme": "skycity", "bgm": "skycity",
		"mob_scene": MOB_CLOUD_SCENE, "mob_airborne": false, "mob_label": "云朵精灵",
		"boss_scene": THUNDER_KING_SCENE, "boss_sfx": "thunder",
		"boss_y": Vector2(375.0, 410.0),
		"boss_banner": "⛈ 雷云王降临！击败它进入梦境星河！", "boss_banner_color": Color(0.75, 0.85, 1.0),
		"ground_color": Color(0.92, 0.96, 1.0), "hint_color": Color(0.18, 0.32, 0.5),
		"hint": "云端天空城：云朵精灵缓慢漂浮 · 彩虹桥与漂浮城堡 · 踩它得15分 · 磁铁吸金币 · 连击10狂热翻倍 · 第3只小狼换成雷云王Boss",
		"enter_banner": "☁️ 第十三关：云端天空城！", "enter_banner_color": Color(0.65, 0.88, 1.0),
		"clear_title": "🎉 第十三关通关！", "clear_sub": "雷云王已被击败，下一站：梦境星河",
		"clear_restart": "按 空格 / 回车 进入第十四关 · 按 R 从头再玩",
	},
	{
		"theme": "dream", "bgm": "dream",
		"mob_scene": MOB_STAR_SCENE, "mob_airborne": false, "mob_label": "星星精灵",
		"boss_scene": MOON_GUARDIAN_SCENE, "boss_sfx": "moon",
		"boss_y": Vector2(375.0, 410.0),
		"boss_banner": "🌙 月亮守护者降临！击败它进入太空！", "boss_banner_color": Color(0.85, 0.75, 1.0),
		"ground_color": Color(0.42, 0.30, 0.58), "hint_color": Color(0.95, 0.90, 1.0),
		"hint": "梦境星河：星星精灵旋转漂浮 · 银河与月亮船 · 踩它得15分 · 磁铁吸金币 · 连击10狂热翻倍 · 第3只小狼换成月亮守护者Boss",
		"enter_banner": "🌌 第十四关：梦境星河！", "enter_banner_color": Color(0.75, 0.6, 1.0),
		"clear_title": "🎉 第十四关通关！", "clear_sub": "月亮守护者已被击败，下一站：太空",
		"clear_restart": "按 空格 / 回车 进入第十五关 · 按 R 从头再玩",
	},
	{
		"theme": "space", "bgm": "space",
		"mob_scene": MOB_METEOR_SCENE, "mob_airborne": false, "mob_label": "陨石",
		"boss_scene": ALIEN_SCENE, "boss_sfx": "alien",
		"boss_y": Vector2(375.0, 410.0),
		"boss_banner": "🛸 外星飞船降临！击败它进入飞船内部！", "boss_banner_color": Color(0.5, 1.0, 0.8),
		"ground_color": Color(0.12, 0.14, 0.20), "hint_color": Color(0.85, 0.92, 1.0),
		"hint": "太空：陨石旋转漂移、带发光裂纹 · 踩它得15分 · 第3只小狼换成外星飞船Boss，击败后进入飞船内部",
		"enter_banner": "🚀 第十五关：太空！", "enter_banner_color": Color(0.6, 0.75, 1.0),
		"clear_title": "🎉 第十五关通关！", "clear_sub": "外星飞船已被击败，小林酱被邀请登上飞船内部……",
		"clear_restart": "按 空格 / 回车 进入飞船内部 · 按 R 从头再玩",
	},
	{
		"theme": "cyber", "bgm": "cyber",
		"mob_scene": MOB_DRONE_SCENE, "mob_airborne": false, "mob_label": "巡逻无人机",
		"boss_scene": AI_CORE_SCENE, "boss_sfx": "aicore",
		"boss_y": Vector2(370.0, 405.0),
		"boss_banner": "🤖 飞船核心「赛博之眼」苏醒！击败它完成最终冒险！", "boss_banner_color": Color(0.3, 1.0, 0.95),
		"ground_color": Color(0.06, 0.08, 0.15), "hint_color": Color(0.75, 1.0, 0.95),
		"hint": "飞船内部：霓虹舱室 + 数据流 + 全息投影 + 巡逻无人机 · 踩它得15分 · 第3只小狼换成飞船核心「赛博之眼」，击败即全部通关",
		"enter_banner": "🛸 第十六关：飞船内部！", "enter_banner_color": Color(0.3, 1.0, 0.95),
		"clear_title": "🏆 全部通关！", "clear_sub": "赛博之眼已被击败，小林酱完成了全部 16 关的冒险！",
		"clear_restart": "按 空格 / 回车 观看剧终彩蛋 · 按 R 从头再玩",
	},
]

@onready var player: CharacterBody2D = $Player
@onready var enemies: Node2D = $Enemies
@onready var coins: Node2D = $Coins
@onready var shields: Node2D = $Shields
@onready var magnets: Node2D = $Magnets
@onready var spawn_timer: Timer = $SpawnTimer
@onready var coin_timer: Timer = $CoinTimer
@onready var hud: CanvasLayer = $HUD
@onready var scoreboard: Control = $HUD/Scoreboard
@onready var game_over_panel: ColorRect = $HUD/GameOverPanel
@onready var game_over_title_label: Label = $HUD/GameOverPanel/TitleLabel
@onready var game_over_restart_label: Label = $HUD/GameOverPanel/RestartLabel
@onready var final_score_label: Label = $HUD/GameOverPanel/FinalScoreLabel
@onready var rank_hint_label: Label = $HUD/GameOverPanel/RankHintLabel
@onready var leaderboard_panel: Control = $HUD/GameOverPanel/LeaderboardPanel
@onready var leaderboard: Node = $Leaderboard
@onready var level_clear_panel: ColorRect = $HUD/LevelClearPanel
@onready var retry_panel: ColorRect = $HUD/RetryPanel
@onready var retry_title_label: Label = $HUD/RetryPanel/TitleLabel
@onready var retry_msg_label: Label = $HUD/RetryPanel/MessageLabel
@onready var retry_hint_label: Label = $HUD/RetryPanel/RestartLabel
@onready var clear_score_label: Label = $HUD/LevelClearPanel/ClearScoreLabel
@onready var clear_title_label: Label = $HUD/LevelClearPanel/TitleLabel
@onready var clear_sub_label: Label = $HUD/LevelClearPanel/SubLabel
@onready var clear_restart_label: Label = $HUD/LevelClearPanel/RestartLabel
@onready var background: Node2D = $Background
@onready var ground_tint: ColorRect = $Ground/ColorRect

var score: int = 0
var combo: int = 0
var best_combo: int = 0
var elapsed: float = 0.0
var is_game_over: bool = false
var coins_collected: int = 0
var hearts_earned: int = 0
var enemies_spawned: int = 0
var wolves_spawned: int = 0
var magnet_time: float = 0.0       # 磁铁剩余时间（吸金币）
var is_level_clear: bool = false
var current_level: int = 0
var attempts_left: int = 3          # 本关剩余机会（每次进入新关重置为 3）
var is_retry_pending: bool = false  # 死亡但还有机会，等待玩家重试本关
var level_entry_score: int = 0      # 进入本关时的分数快照（重试时回退到该值）
var level_entry_best_combo: int = 0 # 进入本关时的最高连击快照
var _audio: Node = null
var _bgm: Node = null
var is_transitioning: bool = false  # 关卡过渡动画播放中，屏蔽输入
var pause_panel: Control = null

# 难度参数（由 GameConfig 覆盖）
var diff_cfg: Dictionary = {}
var speed_mult: float = 1.0
var coins_per_heart: int = 3
var enemies_per_shield: int = 12
var enemies_per_wolf: int = 25
var boss_hp: int = 3
var wolf_hp: int = 2

func _ready() -> void:
	I18n.language_changed.connect(_on_language_changed)
	_audio = get_tree().get_first_node_in_group("audio_manager")
	_bgm = get_tree().get_first_node_in_group("bgm_manager")
	_apply_difficulty()
	current_level = clampi(GameConfig.start_level, 0, LEVELS.size() - 1)
	randomize()
	# 应用难度到玩家（生命与无敌时长）；_ready 阶段玩家已就位
	player.max_health = int(diff_cfg["player_health"])
	player.invincible_duration = float(diff_cfg["invincible"])
	player.health = player.max_health
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	coin_timer.timeout.connect(_on_coin_timer_timeout)
	player.died.connect(_on_player_died)
	player.shield_broken.connect(_on_shield_broken)
	game_over_panel.hide()
	level_clear_panel.hide()
	retry_panel.hide()
	# 自定义绘制的面板默认 mouse_filter=STOP 会吞掉点击，改为穿透以接收触屏点按
	game_over_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	level_clear_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	retry_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_label_text(game_over_title_label, "游戏结束")
	_set_label_text(game_over_restart_label, "按 R / 回车 / 空格 或点击屏幕 重新开始")
	# 创建暂停面板（挂到 HUD，暂停时仍可交互）
	pause_panel = PAUSE_PANEL_SCRIPT.new()
	pause_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud.add_child(pause_panel)
	pause_panel.resume_requested.connect(_on_pause_resume)
	pause_panel.restart_requested.connect(_on_pause_restart)
	pause_panel.quit_requested.connect(_on_pause_quit)
	_apply_level_theme()
	_refresh_hud()
	_update_attempts_label()
	_schedule_spawn()
	_schedule_coin()
	if _bgm:
		var cfg: Dictionary = LEVELS[current_level]
		_bgm.call("play", str(cfg["bgm"]))

# 从 GameConfig 读取难度参数，覆盖默认（简单）值
func _apply_difficulty() -> void:
	diff_cfg = GameConfig.config()
	speed_mult = float(diff_cfg["enemy_speed"])
	coins_per_heart = int(diff_cfg["coins_per_heart"])
	enemies_per_shield = int(diff_cfg["enemies_per_shield"])
	enemies_per_wolf = int(diff_cfg["enemies_per_wolf"])
	boss_hp = int(diff_cfg["boss_hp"])
	wolf_hp = int(diff_cfg["wolf_hp"])

# 按当前关卡设置背景主题、地面色与提示文字
func _apply_level_theme() -> void:
	var cfg: Dictionary = LEVELS[current_level]
	background.call("set_theme", str(cfg["theme"]))
	var gc: Color = cfg["ground_color"]
	ground_tint.color = gc
	var hc: Color = cfg["hint_color"]
	var hint: Label = _hint_label()
	hint.add_theme_color_override("font_color", hc)
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.add_theme_font_size_override("font_size", 12 if I18n.is_en() else 15)
	_set_label_text(hint, str(cfg["hint"]))

func _hint_label() -> Label:
	return $HUD/HintLabel as Label

# 统一设置可随语言实时刷新的文本（保存原文与参数）
func _set_label_text(label: Label, raw: String, args: Array = []) -> void:
	label.set_meta("i18n_raw", raw)
	label.set_meta("i18n_args", args)
	label.text = I18n.t(raw) % args if args.size() > 0 else I18n.t(raw)

func _refresh_all_labels(node: Node) -> void:
	if node is Label and node.has_meta("i18n_raw"):
		var raw: String = str(node.get_meta("i18n_raw"))
		var args: Array = node.get_meta("i18n_args", [])
		node.text = I18n.t(raw) % args if args.size() > 0 else I18n.t(raw)
	for c in node.get_children():
		_refresh_all_labels(c)

func _on_language_changed() -> void:
	_apply_level_theme()
	_update_attempts_label()
	_refresh_all_labels(hud)
	if is_retry_pending:
		_set_label_text(retry_msg_label, "第 %d 关「%s」· 剩余 %d 次机会",
			[current_level + 1, _level_short_name(current_level), attempts_left])

func _process(delta: float) -> void:
	if is_game_over or is_level_clear:
		return
	elapsed += delta
	# 磁铁计时：结束或持续时同步金币的吸引目标
	if magnet_time > 0.0:
		magnet_time = maxf(0.0, magnet_time - delta)
		for c in coins.get_children():
			c.call("set_magnet_target", player if magnet_time > 0.0 else null)
		scoreboard.call("set_magnet", magnet_time)
	# 狂热状态倒计时（HUD 显示）
	scoreboard.call("set_fever", player.fever_time)

func _schedule_spawn() -> void:
	# 刷怪间隔随难度与时间变化（各难度基础/下限/衰减不同）
	var interval := maxf(float(diff_cfg["spawn_min"]),
		float(diff_cfg["spawn_base"]) - elapsed * float(diff_cfg["spawn_decay"]))
	spawn_timer.start(interval)

func _on_spawn_timer_timeout() -> void:
	if is_game_over or is_level_clear:
		return
	var cfg: Dictionary = LEVELS[current_level]
	# 关卡有专属小怪则用差异化敌人，否则用默认蓝方块
	var mob_scene: PackedScene = cfg.get("mob_scene", ENEMY_SCENE) as PackedScene
	var enemy: Area2D = mob_scene.instantiate()
	enemy.position.x = 1020.0
	# 差异化敌人（冰滑鼠/熔岩弹）贴地生成，垂直运动由各自脚本控制；默认敌人保留少量空中刷新
	var airborne: bool = cfg.get("mob_airborne", true)
	if airborne and randf() < 0.15:
		enemy.position.y = randf_range(300.0, 410.0)
	else:
		enemy.position.y = 450.0
	enemy.speed = (randf_range(105.0, 145.0) + minf(elapsed * 0.35, 25.0)) * speed_mult
	enemies.add_child(enemy)
	enemy.stomped.connect(_on_enemy_stomped)
	enemy.hit_player.connect(_on_enemy_hit_player)

	# 里程碑：累计生成敌人数达到阈值时触发奖励 / Boss
	enemies_spawned += 1
	if enemies_spawned % enemies_per_shield == 0:
		_spawn_shield()
	if enemies_spawned % 8 == 0:
		_spawn_magnet()
	if enemies_spawned % enemies_per_wolf == 0:
		wolves_spawned += 1
		if wolves_spawned >= WOLVES_PER_LEVEL:
			_spawn_boss()
		else:
			_spawn_wolf()
	_schedule_spawn()

# 护盾奖励：护盾道具用独立计时器延迟入场，避免与普通敌人同时重叠
func _spawn_shield() -> void:
	if is_game_over:
		return
	var shield: Area2D = SHIELD_SCENE.instantiate()
	shield.position = Vector2(1050.0, randf_range(400.0, 445.0))
	shield.speed = randf_range(85.0, 115.0)
	shields.add_child(shield)
	shield.collected.connect(_on_shield_collected)
	_show_banner("🛡 护盾奖励出现！", Color(0.4, 0.9, 1.0))

# 磁铁道具：每 8 个敌人出现一次，激活 6 秒自动吸金币
func _spawn_magnet() -> void:
	if is_game_over:
		return
	var magnet: Area2D = MAGNET_SCENE.instantiate()
	magnet.position = Vector2(1050.0, randf_range(360.0, 430.0))
	magnet.speed = randf_range(95.0, 125.0)
	magnets.add_child(magnet)
	magnet.collected.connect(_on_magnet_collected)

func _on_magnet_collected() -> void:
	if is_game_over:
		return
	magnet_time = 6.0
	if _audio:
		_audio.call("play_magnet")
	_show_banner("🧲 磁铁激活！金币飞过来啦！", Color(1.0, 0.4, 0.5))
	_show_popup("+6秒 吸金币", player.global_position + Vector2(0, -60))

# 小狼 Boss：更灵活的敌人，2 点血
func _spawn_wolf() -> void:
	if is_game_over:
		return
	var wolf: Area2D = WOLF_SCENE.instantiate()
	wolf.position = Vector2(1080.0, randf_range(410.0, 445.0))
	wolf.speed = (randf_range(140.0, 175.0) + minf(elapsed * 0.6, 35.0)) * speed_mult
	# 小狼血量随难度（简单 2 / 普通 2 / 困难 3）；其 _ready 会用 max_hp 初始化 hp
	wolf.set("max_hp", wolf_hp)
	enemies.add_child(wolf)
	wolf.stomped.connect(_on_enemy_stomped)
	wolf.hit_player.connect(_on_enemy_hit_player)
	if _audio:
		_audio.call("play_wolf")
	_show_banner("🐺 小狼 Boss 来袭！", Color(1.0, 0.55, 0.4))

# 当前关最终大 Boss：按关卡配置生成（狼王 / 老虎 / 雪豹王 / 熔岩霸主）
# 击败后本关通关；若漏踩让它离场，后续每 25 敌仍会再刷一次，不会卡关。
func _spawn_boss() -> void:
	if is_game_over or is_level_clear:
		return
	var cfg: Dictionary = LEVELS[current_level]
	var boss_scene: PackedScene = cfg["boss_scene"]
	var boss: Area2D = boss_scene.instantiate()
	var by: Vector2 = cfg["boss_y"]
	boss.position = Vector2(1120.0, randf_range(by.x, by.y))
	# 大 Boss 血量随难度（简单 3 / 普通 4 / 困难 5）；_ready 会用 max_hp 初始化 hp
	boss.set("max_hp", boss_hp)
	enemies.add_child(boss)
	boss.stomped.connect(_on_enemy_stomped)
	boss.hit_player.connect(_on_enemy_hit_player)
	boss.defeated.connect(_on_boss_defeated)
	if _audio:
		_audio.call("play_" + str(cfg["boss_sfx"]))
	var bc: Color = cfg["boss_banner_color"]
	_show_banner(str(cfg["boss_banner"]), bc)

# 击败本关最终 Boss → 通关（最后一关则全部通关）
func _on_boss_defeated() -> void:
	if is_game_over or is_level_clear:
		return
	is_level_clear = true
	spawn_timer.stop()
	coin_timer.stop()
	if _audio:
		_audio.call("play_victory")
	# 剩余敌人和道具清场
	for child in enemies.get_children():
		child.queue_free()
	for child in coins.get_children():
		child.queue_free()
	for child in shields.get_children():
		child.queue_free()
	for child in magnets.get_children():
		child.queue_free()
	magnet_time = 0.0
	var cfg: Dictionary = LEVELS[current_level]
	_set_label_text(clear_score_label, "本关得分: %d    最高连击: x%d", [score, best_combo])
	_set_label_text(clear_title_label, str(cfg["clear_title"]))
	_set_label_text(clear_sub_label, str(cfg["clear_sub"]))
	var clear_hint: String = I18n.t(str(cfg["clear_restart"]))
	clear_hint += " (or tap to continue)" if I18n.is_en() else " · 或点击屏幕继续"
	_set_label_text(clear_restart_label, clear_hint)
	level_clear_panel.show()
	# 全部通关：记录分数用于剧终彩蛋，并提交排行榜
	if current_level == LEVELS.size() - 1:
		GameConfig.final_score = score
		GameConfig.final_combo = best_combo
		if _audio:
			_audio.call("play_ending_chime")
		leaderboard.call("submit", score, best_combo)

func _on_shield_collected() -> void:
	if is_game_over:
		return
	player.call("add_shield")
	if _audio:
		_audio.call("play_shield")
	scoreboard.call("set_shields", player.shields)
	_show_popup("+1 护盾 🛡", player.global_position + Vector2(0, -60))

func _on_shield_broken() -> void:
	if _audio:
		_audio.call("play_shield_break")
	scoreboard.call("set_shields", player.shields)
	_show_popup("护盾抵挡！", player.global_position + Vector2(0, -60))

# 屏幕中央的横幅提示（大字，向上淡出）
func _show_banner(text: String, color: Color, args: Array = []) -> void:
	var label := Label.new()
	_set_label_text(label, text, args)
	label.position = Vector2(480.0, 180.0)
	label.add_theme_font_size_override("font_size", 30)
	label.add_theme_color_override("font_color", color)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.size = Vector2(600.0, 50.0)
	label.position.x -= 300.0
	hud.add_child(label)
	var tween := create_tween()
	tween.tween_interval(0.9)
	tween.tween_property(label, "position:y", label.position.y - 30.0, 0.5)
	tween.parallel().tween_property(label, "modulate:a", 0.0, 0.5)
	tween.tween_callback(label.queue_free)

# 金币生成：间隔 3.5~6 秒，比敌人稀疏一些
func _schedule_coin() -> void:
	if is_game_over:
		return
	coin_timer.start(randf_range(3.5, 6.0))

func _on_coin_timer_timeout() -> void:
	if is_game_over:
		return
	var coin: Area2D = COIN_SCENE.instantiate()
	coin.position.x = 1020.0
	# 大部分贴地附近（玩家跳起可及），少量在空中
	if randf() < 0.8:
		coin.position.y = randf_range(400.0, 445.0)
	else:
		coin.position.y = randf_range(300.0, 380.0)
	coin.speed = randf_range(90.0, 125.0)
	coins.add_child(coin)
	coin.collected.connect(_on_coin_collected)
	_schedule_coin()

func _on_coin_collected(at: Vector2) -> void:
	if is_game_over:
		return
	coins_collected += 1
	score += 5
	if _audio:
		_audio.call("play_coin")
	scoreboard.call("set_score", score, true)
	scoreboard.call("set_coins", coins_collected)
	_show_popup("+5", at + Vector2(0, -20))

	# 集满 3 枚 → 加 1 点血（上限 max_health）
	if coins_collected >= coins_per_heart:
		coins_collected = 0
		scoreboard.call("set_coins", 0)
		if player.heal(1):
			hearts_earned += 1
			if _audio:
				_audio.call("play_heal")
			scoreboard.call("set_health", player.health, player.max_health)
			scoreboard.call("flash_heal")
			_show_popup("+1 生命 ❤", player.global_position + Vector2(0, -60))
		else:
			# 满血时集满金币，改为额外加分作为补偿
			score += 30
			scoreboard.call("set_score", score, true)
			_show_popup("生命已满 +30", player.global_position + Vector2(0, -60))
	_refresh_hud()

func _on_enemy_stomped(points: int) -> void:
	combo += 1
	best_combo = maxi(best_combo, combo)
	# 狂热状态：每达到 10 连击触发一次，8 秒内得分翻倍 + 金光
	if combo > 0 and combo % 10 == 0:
		player.trigger_fever(8.0)
		if _audio:
			_audio.call("play_fever")
		_show_banner("🔥 狂热状态！8 秒得分翻倍！", Color(1.0, 0.72, 0.2))
	var mult: int = 2 if player.fever_time > 0.0 else 1
	var gained := points * mini(combo, 5) * mult
	score += gained
	if _audio:
		_audio.call("play_stomp", combo)
	scoreboard.call("set_score", score, true)
	scoreboard.call("set_combo", combo)
	scoreboard.call("set_fever", player.fever_time)
	_refresh_hud()
	_show_popup("+%d" % gained, player.global_position + Vector2(0, -50))

func _on_enemy_hit_player() -> void:
	if is_game_over:
		return
	combo = 0
	var had_health: int = player.health
	player.take_damage()
	if player.health < had_health:
		if _audio:
			_audio.call("play_hurt")
		scoreboard.call("set_health", player.health, player.max_health)
	scoreboard.call("set_combo", combo)
	_refresh_hud()

func _refresh_hud() -> void:
	scoreboard.call("set_score", score, false)
	scoreboard.call("set_health", player.health, player.max_health)
	scoreboard.call("set_combo", combo)
	scoreboard.call("set_coins", coins_collected, coins_per_heart)
	scoreboard.call("set_shields", player.shields)

func _show_popup(text: String, pos: Vector2) -> void:
	var label := Label.new()
	_set_label_text(label, text)
	label.position = pos
	label.add_theme_font_size_override("font_size", 22)
	label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.3))
	hud.add_child(label)
	var tween := create_tween()
	tween.tween_property(label, "position:y", label.position.y - 55.0, 0.6)
	tween.parallel().tween_property(label, "modulate:a", 0.0, 0.6)
	tween.tween_callback(label.queue_free)

func _on_player_died() -> void:
	# 死亡即暂停游戏（计时器、刷怪、输入都走 game_over 分支）
	is_game_over = true
	spawn_timer.stop()
	coin_timer.stop()
	if _audio:
		_audio.call("play_gameover")

	attempts_left -= 1
	_update_attempts_label()

	if attempts_left > 0:
		# 还有机会：本次失败只重试当前关，不结算排行榜
		is_retry_pending = true
		_set_label_text(retry_title_label, "💔 本关失败，还有机会！")
		_set_label_text(retry_msg_label, "第 %d 关「%s」· 剩余 %d 次机会", [current_level + 1, _level_short_name(current_level), attempts_left])
		_set_label_text(retry_hint_label, "按 空格 / 回车 或点击屏幕 重试本关（分数回到进关时）· 按 R 从头再玩")
		retry_panel.show()
		return

	# 三次机会用尽：本局真正结束，提交排行榜，从头开始
	is_retry_pending = false
	retry_panel.hide()
	var rank: int = int(leaderboard.call("submit", score, best_combo))
	if rank > 0:
		_set_label_text(rank_hint_label, "🎉 上榜第 %d 名！", [rank])
		rank_hint_label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.35))
		if _audio:
			_audio.call("play_rank")
	else:
		_set_label_text(rank_hint_label, "再接再厉，冲进前五！")
		rank_hint_label.add_theme_color_override("font_color", Color(0.75, 0.78, 0.9))
	_set_label_text(final_score_label, "本局得分: %d    最高连击: x%d", [score, best_combo])
	leaderboard_panel.call("show_board")
	game_over_panel.show()

# 重试当前关：分数回退到进关快照，玩家满血、清空道具与本关计数
func retry_level() -> void:
	if not is_retry_pending:
		return
	is_retry_pending = false
	_clear_entities()
	score = level_entry_score
	best_combo = level_entry_best_combo
	combo = 0
	coins_collected = 0
	player.health = player.max_health
	player.shields = 0
	player.can_control = true
	player.is_invincible = false
	player.fever_time = 0.0
	magnet_time = 0.0
	player.visible = true
	player.global_position = Vector2(480, 300)
	player.velocity = Vector2.ZERO
	wolves_spawned = 0
	enemies_spawned = 0
	elapsed = 0.0
	is_game_over = false
	is_level_clear = false
	retry_panel.hide()
	scoreboard.call("reset")
	_refresh_hud()
	_update_attempts_label()
	var used: int = ATTEMPTS_PER_LEVEL - attempts_left
	_show_banner("💪 第 %d 次机会 · 再战「%s」！", Color(1.0, 0.72, 0.4), [used, _level_short_name(current_level)])
	_schedule_spawn()
	_schedule_coin()

# HUD 左上角的机会提示（● 剩余 / ○ 已用）
func _update_attempts_label() -> void:
	var label: Label = $HUD/AttemptsLabel
	if label == null:
		return
	var dots: String = ""
	for i in range(ATTEMPTS_PER_LEVEL):
		dots += "●" if i < attempts_left else "○"
	_set_label_text(label, "机会 %s (%d/%d)", [dots, attempts_left, ATTEMPTS_PER_LEVEL])
	label.add_theme_color_override("font_color", Color(1.0, 0.35, 0.35) if attempts_left <= 1 else Color(1.0, 0.85, 0.4))

func _level_short_name(level: int) -> String:
	if level >= 0 and level < GameConfig.level_count():
		return GameConfig.level_name(level)
	return I18n.t("关卡")

# ---- Esc 暂停流程 ----
func _open_pause() -> void:
	if get_tree().paused or pause_panel == null or is_game_over or is_level_clear or is_retry_pending:
		return
	get_tree().paused = true
	pause_panel.open_pause()
	var vp := get_viewport()
	if vp:
		vp.set_input_as_handled()

func _on_pause_resume() -> void:
	get_tree().paused = false
	if pause_panel:
		pause_panel.hide()

func _on_pause_restart() -> void:
	get_tree().paused = false
	if pause_panel:
		pause_panel.hide()
	reset_game()

func _on_pause_quit() -> void:
	# 先恢复运行并安全移除暂停面板，等本次输入事件全部分发完再切场景
	get_tree().paused = false
	if pause_panel:
		var p: Control = pause_panel
		pause_panel = null
		p.hide()
		p.queue_free()
	call_deferred("_goto_start_screen")

func _goto_start_screen() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/start_screen.tscn")

func _unhandled_input(event: InputEvent) -> void:
	# 过渡动画播放中：交给过渡层处理跳过，这里屏蔽其它输入
	if is_transitioning:
		return
	# Esc 暂停（结算/重试面板显示时不弹暂停）
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		if not is_game_over and not is_level_clear and not is_retry_pending:
			_open_pause()
		return
	# 死亡但还有机会：空格/回车或点击屏幕重试当前关，R 从头再玩
	if is_retry_pending:
		if event is InputEventKey and event.pressed and not event.echo:
			if event.keycode == KEY_R:
				reset_game()
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
				retry_level()
		elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			retry_level()
		return
	if is_game_over:
		if event is InputEventKey and event.pressed and not event.echo:
			if event.keycode == KEY_R or event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
				reset_game()
		elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			reset_game()
		return
	if is_level_clear:
		if event is InputEventKey and event.pressed and not event.echo:
			if event.keycode == KEY_R:
				reset_game()
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
				_advance_from_clear()
		elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			_advance_from_clear()

func _advance_from_clear() -> void:
	if current_level < LEVELS.size() - 1:
		_start_transition()
	else:
		# 最后一关通关 → 播放剧终彩蛋动画
		get_tree().change_scene_to_packed(ENDING_SCENE)

# 播放关卡过渡动画，结束后再真正进入下一关
func _start_transition() -> void:
	if is_transitioning:
		return
	is_transitioning = true
	var next: int = current_level + 1
	var next_cfg: Dictionary = LEVELS[next]
	# 从 boss_banner 提取 Boss 名（形如 "🐙 大王乌贼降临！..."）
	var boss_name: String = ""
	var banner: String = str(next_cfg["boss_banner"])
	var come_idx: int = banner.find("降临")
	if come_idx > 0:
		var head: String = banner.substr(0, come_idx)
		var space: int = head.find(" ")
		boss_name = head.substr(space + 1) if space >= 0 else head
	else:
		var lb: int = banner.find("「")
		var rb: int = banner.find("」", lb + 1) if lb >= 0 else -1
		if lb >= 0 and rb > lb:
			boss_name = banner.substr(lb + 1, rb - lb - 1)
	# 实例化过渡层（用 CanvasLayer 包裹，保证绘制在最上层）
	var holder := CanvasLayer.new()
	holder.layer = 100
	add_child(holder)
	var trans: Control = LEVEL_TRANSITION_SCRIPT.new()
	holder.add_child(trans)
	trans.from_level = current_level
	trans.to_level = next
	trans.theme_color = next_cfg["ground_color"]
	trans.boss_label = I18n.t(boss_name)
	trans.on_finished = Callable(self, "_on_transition_finished")

func _on_transition_finished() -> void:
	is_transitioning = false
	next_level()

# 进入下一关：清场、换主题、换 BGM、重置本关计数，保留累计分数与生命
func next_level() -> void:
	if current_level >= LEVELS.size() - 1:
		return
	_clear_entities()
	current_level += 1
	# 新关卡：满 3 次机会，记录进关分数快照（重试时回退到该值）
	attempts_left = ATTEMPTS_PER_LEVEL
	is_retry_pending = false
	level_entry_score = score
	level_entry_best_combo = best_combo
	# 本关计数重置（分数、生命、连击保留）
	wolves_spawned = 0
	enemies_spawned = 0
	coins_collected = 0
	elapsed = 0.0
	is_level_clear = false
	level_clear_panel.hide()
	# 玩家回到起点，保留生命与护盾
	player.can_control = true
	player.global_position = Vector2(480, 300)
	player.velocity = Vector2.ZERO
	player.fever_time = 0.0
	magnet_time = 0.0
	_apply_level_theme()
	_refresh_hud()
	_update_attempts_label()
	var cfg: Dictionary = LEVELS[current_level]
	if _bgm:
		_bgm.call("play", str(cfg["bgm"]))
	var bc: Color = cfg["enter_banner_color"]
	_show_banner(str(cfg["enter_banner"]), bc)
	_schedule_spawn()
	_schedule_coin()

# 清空所有敌人、金币、护盾与磁铁道具
func _clear_entities() -> void:
	for child in enemies.get_children():
		child.queue_free()
	for child in coins.get_children():
		child.queue_free()
	for child in shields.get_children():
		child.queue_free()
	for child in magnets.get_children():
		child.queue_free()
	magnet_time = 0.0
	for child in magnets.get_children():
		child.queue_free()

# 显式重置整局状态，避免依赖场景重载导致的状态残留
func reset_game() -> void:
	_clear_entities()
	# 重新应用难度（用户在启动屏的选择），从所选起始关卡开始
	_apply_difficulty()
	current_level = clampi(GameConfig.start_level, 0, LEVELS.size() - 1)
	player.max_health = int(diff_cfg["player_health"])
	player.invincible_duration = float(diff_cfg["invincible"])
	attempts_left = ATTEMPTS_PER_LEVEL
	is_retry_pending = false
	level_entry_score = 0
	level_entry_best_combo = 0
	retry_panel.hide()
	_apply_level_theme()
	var cfg: Dictionary = LEVELS[current_level]
	if _bgm:
		_bgm.call("play", str(cfg["bgm"]))
	# 重置玩家状态
	player.health = player.max_health
	player.shields = 0
	player.can_control = true
	player.is_invincible = false
	player.fever_time = 0.0
	magnet_time = 0.0
	player.visible = true
	player.global_position = Vector2(480, 300)
	player.velocity = Vector2.ZERO
	# 重置计分与计时
	score = 0
	combo = 0
	best_combo = 0
	coins_collected = 0
	hearts_earned = 0
	enemies_spawned = 0
	wolves_spawned = 0
	elapsed = 0.0
	is_game_over = false
	is_level_clear = false
	game_over_panel.hide()
	level_clear_panel.hide()
	retry_panel.hide()
	scoreboard.call("reset")
	_refresh_hud()
	_update_attempts_label()
	_schedule_spawn()
	_schedule_coin()
