extends Area2D

## 火山关差异化敌人：熔岩弹
## 像火山喷发一样，从地面弹起—抛物线滞空—落地溅火星—短暂停顿—再弹起，
## 同时持续向左移动。黑曜石球体 + 发光熔岩裂纹 + 顶部火苗。
## 1 击踩踏消灭，points 高于普通蓝方块，儿童友好（弹跳幅度适中、落地有停顿）。

signal stomped(points: int)
signal hit_player

@export var speed: float = 120.0
@export var points: int = 15

const CYCLE: float = 2.2            # 一次喷发弹跳周期（秒）
const HOP_PHASE: float = 0.72       # 前 72% 为空中抛物线段，其余为落地停顿

var _time: float = 0.0
var _base_y: float = 0.0
var _phase: float = 0.0
var _amp: float = 58.0
var _dead: bool = false
var _audio: Node = null
var _prev_in_cycle: float = 0.0   # 上一帧周期相位，用于检测落地瞬间

func _ready() -> void:
	_base_y = position.y
	_phase = randf_range(0.0, CYCLE)
	_amp = randf_range(38.0, 54.0)
	_audio = get_tree().get_first_node_in_group("audio_manager")
	_prev_in_cycle = fmod(_time + _phase, CYCLE)
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	position.x -= speed * delta
	# 抛物线弹跳：4·amp·u·(1-u) 在 u=0.5 达峰值 amp，两端为 0（贴地）
	var in_cycle: float = fmod(_time + _phase, CYCLE)
	var u: float = clampf(in_cycle / (CYCLE * HOP_PHASE), 0.0, 1.0)
	var hop: float = 4.0 * _amp * u * (1.0 - u)
	position.y = _base_y - hop
	# 从空中段进入落地段的瞬间播放噗声（相位跨过 HOP_PHASE 边界，且非周期回绕）
	var land_at: float = CYCLE * HOP_PHASE
	if _prev_in_cycle < land_at and in_cycle >= land_at:
		if _audio:
			_audio.call("play_land")
	_prev_in_cycle = in_cycle
	if position.x < -80.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	var in_cycle: float = fmod(_time + _phase, CYCLE)
	var landed: bool = in_cycle > CYCLE * HOP_PHASE

	# 落地溅起的火星（扩散的小亮点）
	if landed:
		var spread: float = (in_cycle - CYCLE * HOP_PHASE) / (CYCLE * (1.0 - HOP_PHASE))
		for i in range(6):
			var ang: float = deg_to_rad(200.0 + float(i) * 28.0)
			var r: float = 10.0 + spread * 34.0
			var p := Vector2(cos(ang) * r, sin(ang) * r + 16.0)
			draw_circle(p, 2.6 * (1.0 - spread) + 0.8, Color(1.0, 0.7 - spread * 0.4, 0.2, 0.9 * (1.0 - spread)))

	var rock := Color(0.17, 0.11, 0.11)
	var rock_light := Color(0.30, 0.17, 0.15)
	var lava := Color(1.0, 0.42, 0.08)
	var lava_hot := Color(1.0, 0.86, 0.35)
	var glow: float = 0.82 + sin(_time * 8.0) * 0.18

	# 外圈热浪光晕
	draw_circle(Vector2.ZERO, 21.0, Color(1.0, 0.35, 0.08, 0.12 * glow))
	# 主体（黑曜石球）
	draw_circle(Vector2.ZERO, 17.0, rock)
	draw_circle(Vector2(-5, -5), 11.0, rock_light)
	# 发光熔岩裂纹
	draw_line(Vector2(-11, -8), Vector2(-3, -1), lava * glow, 2.6)
	draw_line(Vector2(-3, -1), Vector2(-9, 9), lava * glow, 2.2)
	draw_line(Vector2(4, -12), Vector2(10, -3), lava * glow, 2.6)
	draw_line(Vector2(10, -3), Vector2(3, 11), lava * glow, 2.2)
	draw_line(Vector2(-11, -8), Vector2(4, -12), lava_hot * glow, 1.3)
	# 顶部火苗
	for i in range(3):
		var fx: float = -8.0 + float(i) * 8.0
		var fh: float = 9.0 + 6.0 * absf(sin(_time * 9.0 + float(i) * 1.3))
		draw_colored_polygon(PackedVector2Array([
			Vector2(fx - 4.0, -15.0), Vector2(fx, -15.0 - fh), Vector2(fx + 4.0, -15.0),
		]), Color(1.0, 0.4 + 0.12 * float(i), 0.1, 0.9))
	# 发光眼睛
	draw_circle(Vector2(-7, -2), 3.2, Color(0.05, 0.02, 0.02))
	draw_circle(Vector2(5, -2), 3.2, Color(0.05, 0.02, 0.02))
	draw_circle(Vector2(-7, -2), 1.9, lava_hot * glow)
	draw_circle(Vector2(5, -2), 1.9, lava_hot * glow)

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	var player_bottom: float = player.global_position.y + 30.0
	var from_above: bool = player_bottom < global_position.y and player.velocity.y > 0.0
	_dead = true
	if from_above:
		player.call("bounce")
		stomped.emit(points)
	else:
		hit_player.emit()
	set_deferred("monitoring", false)
	queue_free()
