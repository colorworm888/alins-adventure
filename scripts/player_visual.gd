extends Node2D

## 主角外观：用代码绘制的小狐狸，带朝向、跑动、跳跃拉伸、落地挤压、眨眼动画

@export var body_color: Color = Color(1.0, 0.62, 0.22)
@export var belly_color: Color = Color(1.0, 0.92, 0.76)
@export var inner_ear_color: Color = Color(1.0, 0.55, 0.58)
@export var cheek_color: Color = Color(1.0, 0.45, 0.5, 0.75)

var _player: CharacterBody2D = null
var _time: float = 0.0
var _facing: float = 1.0
var _squash: float = 0.0
var _land_pulse: float = 0.0
var _was_on_floor: bool = true
var _blink_timer: float = 2.0
var _blink_left: float = 0.0

func _ready() -> void:
	_player = get_parent() as CharacterBody2D

func _process(delta: float) -> void:
	_time += delta
	if _player == null:
		return

	# 朝向跟随水平移动方向
	if absf(_player.velocity.x) > 10.0:
		_facing = signf(_player.velocity.x)

	# 空中拉伸 / 下落微压
	var target := 0.0
	if not _player.is_on_floor():
		target = -0.22 if _player.velocity.y < 0.0 else 0.1
	_squash = lerpf(_squash, target, 0.18)

	# 落地挤压脉冲
	var on_floor := _player.is_on_floor()
	if on_floor and not _was_on_floor:
		_land_pulse = 1.0
	_was_on_floor = on_floor
	_land_pulse = maxf(0.0, _land_pulse - delta * 3.5)

	# 周期性眨眼
	_blink_timer -= delta
	if _blink_timer <= 0.0 and _blink_left <= 0.0:
		_blink_left = 0.13
	if _blink_left > 0.0:
		_blink_left -= delta
		if _blink_left <= 0.0:
			_blink_timer = randf_range(2.0, 4.5)

	queue_redraw()

func _draw() -> void:
	if _player == null:
		return

	var land_squash := sin(_land_pulse * PI) * 0.3
	var total := clampf(_squash + land_squash, -0.4, 0.45)
	var sx := _facing * (1.0 + total)
	var sy := 1.0 - total
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(sx, sy))

	var running := _player.is_on_floor() and absf(_player.velocity.x) > 10.0
	var leg_swing := sin(_time * 15.0) * 6.0 if running else 0.0
	var tail_sway := sin(_time * 5.0) * 7.0
	var ink := Color(0.18, 0.12, 0.16)

	# 尾巴（在身体后层）
	var tail := PackedVector2Array([
		Vector2(-13, 14),
		Vector2(-34, 8 + tail_sway),
		Vector2(-30, -4 + tail_sway),
		Vector2(-11, 6),
	])
	draw_colored_polygon(tail, body_color.darkened(0.12))
	draw_circle(Vector2(-32, 2 + tail_sway), 6.0, belly_color)

	# 脚
	var foot_color := body_color.darkened(0.28)
	draw_circle(Vector2(-9, 25 + leg_swing), 6.0, foot_color)
	draw_circle(Vector2(9, 25 - leg_swing), 6.0, foot_color)

	# 身体（胶囊形）
	draw_rect(Rect2(-16, -12, 32, 34), body_color)
	draw_circle(Vector2(0, -12), 16.0, body_color)
	draw_circle(Vector2(0, 22), 16.0, body_color)

	# 肚皮
	draw_rect(Rect2(-10, -4, 20, 24), belly_color)
	draw_circle(Vector2(0, -4), 10.0, belly_color)
	draw_circle(Vector2(0, 20), 10.0, belly_color)

	# 耳朵
	var ear_l := PackedVector2Array([Vector2(-16, -16), Vector2(-13, -36), Vector2(-2, -22)])
	var ear_r := PackedVector2Array([Vector2(16, -16), Vector2(13, -36), Vector2(2, -22)])
	draw_colored_polygon(ear_l, body_color)
	draw_colored_polygon(ear_r, body_color)
	var ear_in_l := PackedVector2Array([Vector2(-13, -19), Vector2(-12, -30), Vector2(-6, -22)])
	var ear_in_r := PackedVector2Array([Vector2(13, -19), Vector2(12, -30), Vector2(6, -22)])
	draw_colored_polygon(ear_in_l, inner_ear_color)
	draw_colored_polygon(ear_in_r, inner_ear_color)

	# 眼睛（眨眼时变横线）
	if _blink_left > 0.0:
		draw_line(Vector2(-11, -7), Vector2(-4, -7), ink, 2.5)
		draw_line(Vector2(4, -7), Vector2(11, -7), ink, 2.5)
	else:
		draw_circle(Vector2(-7, -7), 4.6, Color.WHITE)
		draw_circle(Vector2(7, -7), 4.6, Color.WHITE)
		draw_circle(Vector2(-6, -7), 2.5, ink)
		draw_circle(Vector2(8, -7), 2.5, ink)
		draw_circle(Vector2(-6.8, -8), 0.9, Color.WHITE)
		draw_circle(Vector2(7.2, -8), 0.9, Color.WHITE)

	# 腮红
	draw_circle(Vector2(-13, 0), 3.2, cheek_color)
	draw_circle(Vector2(13, 0), 3.2, cheek_color)

	# 鼻子与嘴
	var nose := PackedVector2Array([Vector2(-2.5, 1), Vector2(2.5, 1), Vector2(0, 4)])
	draw_colored_polygon(nose, ink)
	draw_line(Vector2(0, 4), Vector2(-3, 7), ink, 1.5)
	draw_line(Vector2(0, 4), Vector2(3, 7), ink, 1.5)

	# 狂热状态：金色火焰光环 + 上升火花
	var fever: float = float(_player.get("fever_time"))
	if fever > 0.0:
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		var fp: float = 0.5 + 0.5 * sin(_time * 9.0)
		draw_circle(Vector2(0, -4), 44.0 + fp * 4.0, Color(1.0, 0.78, 0.25, 0.14 + fp * 0.10))
		draw_arc(Vector2(0, -4), 40.0 + fp * 3.0, 0.0, TAU, 40, Color(1.0, 0.85, 0.35, 0.75), 2.5)
		var orbit: float = _time * 4.0
		for k in range(6):
			var a: float = orbit + TAU * float(k) / 6.0
			var rr: float = 40.0 + sin(_time * 7.0 + float(k)) * 4.0
			draw_circle(Vector2(cos(a), sin(a)) * rr + Vector2(0, -4), 2.4 + fp, Color(1.0, 0.9, 0.4, 0.9))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(sx, sy))

	# 护盾保护膜：环绕身体的青色发光椭圆 + 流动光点
	var shield_count: int = int(_player.get("shields"))
	if shield_count > 0:
		var pulse := 0.5 + 0.5 * sin(_time * 3.5)
		var glow := Color(0.35, 0.85, 1.0, 0.28 + pulse * 0.18)
		var ring := Color(0.55, 0.92, 1.0, 0.75 + pulse * 0.2)
		# 半透明填充
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_circle(Vector2(0, -4), 38.0, Color(0.35, 0.85, 1.0, 0.07 + pulse * 0.05))
		# 外圈椭圆（比身体宽、高一点）
		draw_arc(Vector2(0, -4), 38.0, 0.0, TAU, 40, glow, 3.0)
		draw_arc(Vector2(0, -4), 38.0, 0.0, TAU, 40, ring, 1.2)
		# 多层护盾：额外再画一圈
		if shield_count >= 2:
			draw_arc(Vector2(0, -4), 43.0, 0.0, TAU, 40, Color(0.5, 0.95, 1.0, 0.35), 1.5)
		# 环绕流动光点
		var orbit := _time * 2.2
		for k in range(3):
			var a := orbit + TAU * float(k) / 3.0
			draw_circle(Vector2(cos(a), sin(a)) * 38.0 + Vector2(0, -4), 2.6, Color(0.8, 1.0, 1.0, 0.85))