extends Control

## 关卡过渡动画：通关后进入下一关之间的过场。
## 幕次：① 当前关淡出 ② 箭头+新关emoji弹出 ③ 新关名+主题色横幅 ④ 白光扫过淡出。
## 任意键/点击可跳过；动画结束后回调 on_finished。

const FADE_IN: float = 0.45       # 黑幕淡入
const HOLD1: float = 0.35         # 停一拍
const POP: float = 0.55           # emoji 弹出
const HOLD2: float = 0.75         # 展示关名
const FADE_OUT: float = 0.5       # 淡出

# 供 game_manager 设置
var from_level: int = 0
var to_level: int = 1
var theme_color: Color = Color(0.4, 0.8, 0.5)
var boss_label: String = ""
var on_finished: Callable = Callable()

var _t: float = 0.0
var _font: Font = null
var _audio: Node = null
var _done: bool = false
var _pop_sfx: bool = false

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_font = ThemeDB.fallback_font
	_audio = get_tree().get_first_node_in_group("audio_manager")
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta: float) -> void:
	if _done:
		return
	_t += delta
	# 到 emoji 弹出阶段播一次叮声
	if not _pop_sfx and _t >= FADE_IN + HOLD1:
		_pop_sfx = true
		if _audio:
			_audio.call("play_star")
	if _t >= total_time():
		_finish()
	queue_redraw()

func total_time() -> float:
	return FADE_IN + HOLD1 + POP + HOLD2 + FADE_OUT

func _finish() -> void:
	if _done:
		return
	_done = true
	if on_finished.is_valid():
		on_finished.call()
	var parent: Node = get_parent()
	if parent != null:
		parent.queue_free()
	else:
		queue_free()

func _unhandled_input(event: InputEvent) -> void:
	if _done:
		return
	var is_press: bool = false
	if event is InputEventKey:
		if event.keycode == KEY_L:
			return
		is_press = event.pressed and not event.echo
	elif event is InputEventMouseButton:
		is_press = event.pressed
	if is_press:
		_finish()

func _draw() -> void:
	var total: float = total_time()
	# 黑幕透明度：淡入 → 保持 → 淡出
	var cover: float = 1.0
	var fade_in_end: float = FADE_IN
	var out_start: float = total - FADE_OUT
	if _t < fade_in_end:
		cover = clampf(_t / FADE_IN, 0.0, 1.0)
	elif _t > out_start:
		cover = clampf((total - _t) / FADE_OUT, 0.0, 1.0)
	draw_rect(Rect2(0, 0, 960, 540), Color(0.03, 0.04, 0.09, cover * 0.97))

	# 主题色斜向光带（随淡入出现）
	var band_a: float = clampf((_t - FADE_IN * 0.5) / 0.4, 0.0, 1.0) * cover
	if band_a > 0.0:
		var band := PackedVector2Array([
			Vector2(-200, 540), Vector2(260, 540), Vector2(700, 0), Vector2(240, 0),
		])
		draw_colored_polygon(band, Color(theme_color.r, theme_color.g, theme_color.b, 0.12 * band_a))

	var t2: float = _t - FADE_IN - HOLD1   # emoji 弹出阶段起点
	if _font == null:
		return

	# ① "第 N 关 完成" 标题（淡入阶段显示）
	if _t < FADE_IN + HOLD1 + 0.2:
		var a1: float = clampf(_t / 0.3, 0.0, 1.0) * cover
		draw_string(_font, Vector2(0, 200), I18n.t("第 %d 关 完成！") % (from_level + 1),
			HORIZONTAL_ALIGNMENT_CENTER, 960.0, 30, Color(1, 1, 1, 0.85 * a1))

	# ② 箭头 + 新关 emoji（弹出）
	if t2 >= 0.0:
		var pop_t: float = clampf(t2 / POP, 0.0, 1.0)
		var ease: float = 1.0 - pow(1.0 - pop_t, 3.0)  # ease-out cubic
		var scale: float = 0.3 + 0.7 * ease
		var emoji: String = GameConfig.level_emoji(to_level)
		# emoji 用大号字体绘制，随 scale 放大
		var em_size: int = int(96 * scale)
		draw_string(_font, Vector2(0, 330), emoji, HORIZONTAL_ALIGNMENT_CENTER, 960.0, em_size,
			Color(1, 1, 1, clampf(pop_t * 2.0, 0.0, 1.0) * cover))
		# 箭头
		var arrow_a: float = clampf((t2 - 0.1) / 0.3, 0.0, 1.0) * cover
		draw_string(_font, Vector2(0, 210), "↓", HORIZONTAL_ALIGNMENT_CENTER, 960.0, 42,
			Color(theme_color.r, theme_color.g, theme_color.b, arrow_a))

	# ③ 新关名 + 主题横幅（emoji 弹出后显示）
	var t3: float = t2 - POP
	if t3 >= 0.0:
		var a3: float = clampf(t3 / 0.3, 0.0, 1.0) * cover
		var name: String = GameConfig.level_name(to_level)
		# 主题色横幅底
		draw_rect(Rect2(180, 368, 600, 62), Color(theme_color.r, theme_color.g, theme_color.b, 0.35 * a3))
		draw_rect(Rect2(180, 368, 600, 3), Color(theme_color.r, theme_color.g, theme_color.b, 0.9 * a3))
		draw_rect(Rect2(180, 427, 600, 3), Color(theme_color.r, theme_color.g, theme_color.b, 0.9 * a3))
		draw_string(_font, Vector2(0, 412), I18n.t("第 %d 关 · %s") % [to_level + 1, name],
			HORIZONTAL_ALIGNMENT_CENTER, 960.0, 32, Color(1, 1, 1, a3))
		# Boss 预告
		if boss_label != "":
			draw_string(_font, Vector2(0, 462), I18n.t("⚔ 本关 Boss：") + boss_label,
				HORIZONTAL_ALIGNMENT_CENTER, 960.0, 18,
				Color(theme_color.r, theme_color.g, theme_color.b, 0.9 * a3))

	# ④ 白光扫过（淡出阶段）
	if _t > out_start:
		var p: float = clampf((_t - out_start) / FADE_OUT, 0.0, 1.0)
		var sweep_x: float = -400.0 + 1760.0 * p
		var sweep := PackedVector2Array([
			Vector2(sweep_x, 0), Vector2(sweep_x + 120, 0),
			Vector2(sweep_x - 120, 540), Vector2(sweep_x - 240, 540),
		])
		draw_colored_polygon(sweep, Color(1, 1, 1, 0.25 * (1.0 - p)))

	# 跳过提示
	if _t < total - 0.2:
		draw_string(_font, Vector2(0, 518), I18n.t("按任意键跳过  ›"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 14,
			Color(1, 1, 1, 0.5 * cover))
