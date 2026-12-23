extends Area2D

## 雪原关差异化敌人：冰滑鼠
## 在冰面上滑行——前进速度周期性忽快忽慢（打滑感），身体贴地轻微起伏，
## 身后拖出冰痕与雪花。1 击踩踏消灭，points 高于普通蓝方块，儿童友好（速度温和）。

signal stomped(points: int)
signal hit_player

@export var speed: float = 125.0
@export var points: int = 15

var _time: float = 0.0
var _base_y: float = 0.0
var _phase: float = 0.0
var _dead: bool = false
var _audio: Node = null
var _slide_cd: float = 0.0     # 咻声冷却，避免每个加速周期都响
var _prev_wave: float = 0.0    # 上一帧滑行波形值，用于检测加速波峰

func _ready() -> void:
	_base_y = position.y
	_phase = randf_range(0.0, TAU)
	_audio = get_tree().get_first_node_in_group("audio_manager")
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	# 冰面打滑：速度在 0.68~1.12 倍间平滑波动，比普通敌人更有节奏感
	var wave: float = sin(_time * 2.6 + _phase)
	var glide: float = 0.90 + 0.22 * wave
	position.x -= speed * glide * delta
	# 贴地轻微起伏（滑行颠簸），幅度小，不影响踩踏判定
	position.y = _base_y - absf(sin(_time * 3.2 + _phase)) * 9.0
	# 滑行加速到波峰（波形上升穿过 0.85）时播放咻声，带冷却避免刷屏
	_slide_cd = maxf(0.0, _slide_cd - delta)
	if wave >= 0.85 and _prev_wave < 0.85 and _slide_cd <= 0.0:
		if _audio:
			_audio.call("play_slide")
		_slide_cd = 1.6
	_prev_wave = wave
	if position.x < -80.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	var t: float = _time
	# 冰痕（身体后方两条半透明浅蓝轨迹）
	draw_line(Vector2(16, 6), Vector2(52, 6 + sin(t * 4.0 + _phase) * 3.0), Color(0.75, 0.92, 1.0, 0.35), 2.0)
	draw_line(Vector2(16, 14), Vector2(46, 14 + sin(t * 4.0 + _phase + 1.0) * 3.0), Color(0.75, 0.92, 1.0, 0.25), 1.5)

	var fur := Color(0.66, 0.88, 0.98)
	var shade := Color(0.42, 0.68, 0.86)
	var belly := Color(0.94, 0.98, 1.0)

	# 尾巴（后层，蓬松）
	var tail := PackedVector2Array([
		Vector2(12, 6), Vector2(34, 2 + sin(t * 6.0) * 6.0),
		Vector2(32, -10 + sin(t * 6.0) * 6.0), Vector2(11, -2),
	])
	draw_colored_polygon(tail, shade)

	# 身体（圆润胶囊）
	draw_rect(Rect2(-16, -13, 32, 28), fur)
	draw_circle(Vector2(0, -13), 16.0, fur)
	draw_circle(Vector2(0, 15), 16.0, fur)
	draw_circle(Vector2(-3, 6), 9.0, belly)

	# 头（朝左，圆脸）
	draw_circle(Vector2(-12, -6), 17.0, fur)
	# 圆耳朵
	draw_circle(Vector2(-22, -19), 6.5, shade)
	draw_circle(Vector2(-3, -19), 6.5, shade)
	draw_circle(Vector2(-22, -19), 3.2, Color(1.0, 0.72, 0.78))
	draw_circle(Vector2(-3, -19), 3.2, Color(1.0, 0.72, 0.78))
	# 眼睛（黑豆眼 + 高光）
	draw_circle(Vector2(-19, -8), 3.6, Color(0.12, 0.20, 0.30))
	draw_circle(Vector2(-7, -8), 3.6, Color(0.12, 0.20, 0.30))
	draw_circle(Vector2(-20, -9), 1.3, Color.WHITE)
	draw_circle(Vector2(-8, -9), 1.3, Color.WHITE)
	# 鼻子
	draw_circle(Vector2(-27, 0), 2.8, Color(0.15, 0.25, 0.35))

	# 红围巾（辨识度）
	draw_rect(Rect2(-17, 4, 26, 6), Color(1.0, 0.32, 0.38))
	var scarf := PackedVector2Array([
		Vector2(7, 4), Vector2(24 + sin(t * 6.0) * 5.0, 1 + sin(t * 6.0) * 3.0),
		Vector2(23 + sin(t * 6.0) * 5.0, 10 + sin(t * 6.0) * 3.0), Vector2(7, 10),
	])
	draw_colored_polygon(scarf, Color(0.92, 0.25, 0.34))

	# 飘落的小雪花
	for i in range(2):
		var sx: float = -30.0 + float(i) * 60.0 + sin(t * 2.0 + float(i)) * 8.0
		var sy: float = -26.0 - absf(sin(t * 3.0 + float(i))) * 8.0
		draw_circle(Vector2(sx, sy), 1.8, Color(1.0, 1.0, 1.0, 0.8))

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
