extends Control

## 顶部记分牌：分数滚动动画 + 得分弹跳高亮 + 金币进度 + 心形生命 + 连击徽章

const PANEL_COLOR: Color = Color(0.06, 0.07, 0.14, 0.82)
const BORDER_COLOR: Color = Color(1.0, 0.82, 0.42, 0.9)
const GOLD: Color = Color(1.0, 0.88, 0.42)
const HEART_FULL: Color = Color(1.0, 0.32, 0.42)
const HEART_EMPTY: Color = Color(0.35, 0.35, 0.42)

var _display_score: float = 0.0
var _target_score: int = 0
var _health: int = 3
var _max_health: int = 3
var _combo: int = 0
var _coins: int = 0
var _coins_per_heart: int = 3
var _pulse: float = 0.0
var _heart_pulse: float = 0.0
var _heal_flash: float = 0.0
var _coin_pulse: float = 0.0
var _shields: int = 0
var _shield_pulse: float = 0.0
var _fever_time: float = 0.0
var _magnet_time: float = 0.0
var _font: Font = null

func _ready() -> void:
	_font = ThemeDB.fallback_font
	# 固定尺寸 960x130，避免锚点拉伸导致宽度翻倍
	anchor_left = 0.0
	anchor_top = 0.0
	anchor_right = 0.0
	anchor_bottom = 0.0
	offset_left = 0.0
	offset_top = 0.0
	offset_right = 960.0
	offset_bottom = 130.0
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(delta: float) -> void:
	_display_score = lerpf(_display_score, float(_target_score), 1.0 - exp(-delta * 9.0))
	_pulse = maxf(0.0, _pulse - delta * 2.0)
	_heart_pulse = maxf(0.0, _heart_pulse - delta * 2.5)
	_heal_flash = maxf(0.0, _heal_flash - delta * 1.6)
	_coin_pulse = maxf(0.0, _coin_pulse - delta * 3.0)
	_shield_pulse = maxf(0.0, _shield_pulse - delta * 2.5)
	queue_redraw()

func set_score(value: int, animate: bool = false) -> void:
	_target_score = value
	if animate:
		_pulse = 1.0

func set_health(value: int, maximum: int) -> void:
	if value > _health:
		_heal_flash = 1.0
	elif value < _health:
		_heart_pulse = 1.0
	_health = value
	_max_health = maximum

func set_combo(value: int) -> void:
	_combo = value

func set_coins(value: int, per_heart: int = 3) -> void:
	if value > _coins:
		_coin_pulse = 1.0
	_coins = value
	_coins_per_heart = per_heart

func flash_heal() -> void:
	_heal_flash = 1.0

func set_shields(value: int) -> void:
	if value != _shields:
		_shield_pulse = 1.0
	_shields = value

func set_fever(value: float) -> void:
	_fever_time = value

func set_magnet(value: float) -> void:
	_magnet_time = value

func reset() -> void:
	_target_score = 0
	_display_score = 0.0
	_health = _max_health
	_combo = 0
	_coins = 0
	_shields = 0
	_fever_time = 0.0
	_magnet_time = 0.0
	_pulse = 0.0
	_heart_pulse = 0.0
	_heal_flash = 0.0
	_coin_pulse = 0.0
	_shield_pulse = 0.0

func _draw() -> void:
	if _font == null:
		return
	var cx := size.x * 0.5

	# 记分牌面板
	var panel := Rect2(cx - 330.0, 12.0, 660.0, 106.0)
	draw_rect(panel, PANEL_COLOR)
	draw_rect(panel, BORDER_COLOR, false, 2.0)
	# 面板顶部金色装饰线
	draw_line(Vector2(cx - 315.0, 20.0), Vector2(cx + 315.0, 20.0), Color(1.0, 0.82, 0.42, 0.35), 2.0)
	# 分区竖线
	draw_line(Vector2(cx - 170.0, 28.0), Vector2(cx - 170.0, 102.0), Color(1.0, 0.82, 0.42, 0.2), 1.0)
	draw_line(Vector2(cx + 130.0, 28.0), Vector2(cx + 130.0, 102.0), Color(1.0, 0.82, 0.42, 0.2), 1.0)

	# 左侧：分数区
	draw_string(_font, Vector2(cx - 310.0, 46.0), I18n.t("得分"), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.75, 0.75, 0.85))
	var score_scale := 1.0 + sin(_pulse * PI) * 0.35
	var score_text := str(roundi(_display_score))
	draw_set_transform(Vector2(cx - 310.0, 98.0), 0.0, Vector2(score_scale, score_scale))
	var score_color := GOLD if _pulse > 0.0 else Color(1.0, 0.96, 0.82)
	draw_string(_font, Vector2.ZERO, score_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 40, score_color)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	# 中间左：金币进度
	draw_string(_font, Vector2(cx - 150.0, 46.0), I18n.t("金币"), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.85, 0.78, 0.5))
	var coin_scale := 1.0 + sin(_coin_pulse * PI) * 0.3
	for i in range(_coins_per_heart):
		var gx := cx - 148.0 + float(i) * 34.0
		var lit := i < _coins
		var gc := GOLD if lit else Color(0.3, 0.3, 0.38)
		draw_set_transform(Vector2(gx, 82.0), 0.0, Vector2(coin_scale, coin_scale))
		_draw_coin_icon(Vector2.ZERO, 11.0, gc)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	# 中间右：连击徽章
	if _combo >= 2:
		var badge := Rect2(cx - 10.0, 40.0, 134.0, 46.0)
		var combo_color := Color(1.0, 0.55, 0.2, 0.85)
		draw_rect(badge, combo_color)
		draw_rect(badge, Color(1.0, 0.85, 0.5, 0.9), false, 2.0)
		draw_string(_font, Vector2(cx - 10.0, 70.0), I18n.t("连击 x%d") % _combo, HORIZONTAL_ALIGNMENT_CENTER, 134.0, 22, Color.WHITE)

	# 右侧：生命心形
	var heal_tint := sin(_heal_flash * PI) * 0.5
	draw_string(_font, Vector2(cx + 146.0, 46.0), I18n.t("生命"), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.85, 0.6, 0.65))
	var heart_scale := 1.0 + sin(_heart_pulse * PI) * 0.3 + heal_tint * 0.25
	for i in range(_max_health):
		var hx := cx + 155.0 + float(i) * 38.0
		var color := HEART_FULL if i < _health else HEART_EMPTY
		if heal_tint > 0.0 and i < _health:
			color = color.lerp(Color(0.5, 1.0, 0.6), heal_tint)
		_draw_heart(Vector2(hx, 82.0), 15.0 * heart_scale, color)

	# 最右：护盾数量（青色盾牌图标 + 数量）
	if _shields > 0:
		var shield_scale := 1.0 + sin(_shield_pulse * PI) * 0.35
		draw_set_transform(Vector2(cx + 298.0, 82.0), 0.0, Vector2(shield_scale, shield_scale))
		_draw_shield_icon(Vector2.ZERO, 14.0, Color(0.4, 0.9, 1.0))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_string(_font, Vector2(cx + 284.0, 48.0), "x%d" % _shields, HORIZONTAL_ALIGNMENT_CENTER, 30.0, 16, Color(0.6, 0.92, 1.0))

	# 增益状态条（面板下方）：🔥狂热 / 🧲磁铁 及剩余秒数进度
	var chip_y := 122.0
	if _fever_time > 0.0:
		var w: float = 150.0
		var r: Rect2 = Rect2(cx - 300.0, chip_y, w, 20.0)
		draw_rect(r, Color(0.35, 0.18, 0.05, 0.85))
		draw_rect(r, Color(1.0, 0.65, 0.2, 0.9), false, 1.5)
		draw_rect(Rect2(r.position.x, r.position.y, r.size.x * clampf(_fever_time / 8.0, 0.0, 1.0), r.size.y), Color(1.0, 0.6, 0.15, 0.35))
		draw_string(_font, Vector2(r.position.x + 4.0, chip_y + 15.0), I18n.t("🔥 狂热 ×2  %.1fs") % _fever_time, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(1.0, 0.9, 0.55))
	if _magnet_time > 0.0:
		var w: float = 150.0
		var r: Rect2 = Rect2(cx + 150.0, chip_y, w, 20.0)
		draw_rect(r, Color(0.30, 0.08, 0.12, 0.85))
		draw_rect(r, Color(1.0, 0.4, 0.5, 0.9), false, 1.5)
		draw_rect(Rect2(r.position.x, r.position.y, r.size.x * clampf(_magnet_time / 6.0, 0.0, 1.0), r.size.y), Color(1.0, 0.35, 0.45, 0.35))
		draw_string(_font, Vector2(r.position.x + 4.0, chip_y + 15.0), I18n.t("🧲 吸金币  %.1fs") % _magnet_time, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(1.0, 0.7, 0.75))

func _draw_shield_icon(pos: Vector2, size: float, color: Color) -> void:
	var p := PackedVector2Array([
		pos + Vector2(0, -size),
		pos + Vector2(size * 0.85, -size * 0.6),
		pos + Vector2(size * 0.85, size * 0.3),
		pos + Vector2(0, size),
		pos + Vector2(-size * 0.85, size * 0.3),
		pos + Vector2(-size * 0.85, -size * 0.6),
	])
	draw_colored_polygon(p, color.darkened(0.35))
	draw_polyline(p, color, 1.5, true)

func _draw_coin_icon(pos: Vector2, size: float, color: Color) -> void:
	draw_circle(pos, size, color.darkened(0.3))
	draw_circle(pos, size - 2.5, color)
	draw_arc(pos, size - 2.5, 0.0, TAU, 16, color.lightened(0.35), 1.0)

func _draw_heart(pos: Vector2, size: float, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(20):
		var a := TAU * float(i) / 20.0
		var x := 16.0 * pow(sin(a), 3.0)
		var y := -(13.0 * cos(a) - 5.0 * cos(2.0 * a) - 2.0 * cos(3.0 * a) - cos(4.0 * a))
		points.append(pos + Vector2(x, y) * (size / 16.0))
	draw_colored_polygon(points, color)