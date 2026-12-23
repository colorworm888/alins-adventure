extends Control

## 剧终彩蛋：小林酱大冒险的收尾小故事
## 分幕自动播放（飞船核心破碎 → 外星朋友现身 → 星海同行 → 剧终），可按键跳过
## 结束后按任意键回到开始画面

const START_SCENE := "res://scenes/start_screen.tscn"

var _time: float = 0.0          # 当前幕内计时
var _scene: int = 0             # 当前幕索引
var _font: Font = null
var _finished: bool = false
var _bgm: Node = null
var _audio: Node = null
var _stars: Array[Dictionary] = []
var _hearts: Array[Dictionary] = []

# 每幕时长（秒）
const DURATIONS: Array[float] = [5.0, 5.5, 5.5, 6.0, 99.0]

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_font = ThemeDB.fallback_font
	randomize()
	_bgm = get_tree().get_first_node_in_group("bgm_manager")
	_audio = get_tree().get_first_node_in_group("audio_manager")
	if _bgm:
		_bgm.call("play", "ending")
	if _audio:
		_audio.call("play_ending_chime")
	for i in range(70):
		_stars.append({"x": randf_range(0.0, 960.0), "y": randf_range(0.0, 540.0),
			"size": randf_range(1.0, 3.0), "phase": randf_range(0.0, TAU)})
	for i in range(14):
		_hearts.append({"x": randf_range(0.0, 960.0), "y": randf_range(0.0, 540.0),
			"speed": randf_range(18.0, 42.0), "phase": randf_range(0.0, TAU)})

func _process(delta: float) -> void:
	_time += delta
	if _scene < DURATIONS.size() - 1 and _time >= DURATIONS[_scene]:
		_next_scene()
	# 心形粒子上升
	for h in _hearts:
		h["y"] = float(h["y"]) - float(h["speed"]) * delta
		if float(h["y"]) < -20.0:
			h["y"] = 560.0
			h["x"] = randf_range(0.0, 960.0)
	queue_redraw()

func _next_scene() -> void:
	_scene += 1
	_time = 0.0
	if _audio:
		_audio.call("play_ending_chime")
	if _scene >= DURATIONS.size() - 1:
		_finished = true

func _draw() -> void:
	# 每幕独立背景
	match _scene:
		0:
			_draw_scene_core()
		1:
			_draw_scene_meet()
		2:
			_draw_scene_voyage()
		3:
			_draw_scene_ending()
		_:
			_draw_scene_theend()

	# 通用：星点闪烁（所有幕叠加）
	if _scene >= 1:
		_draw_stars()

	# 字幕（淡入淡出）
	_draw_caption()

	# 顶部小标题
	if _font != null:
		draw_string(_font, Vector2(0.0, 36.0), I18n.t("小林酱大冒险 · 剧终彩蛋"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 17, Color(1.0, 1.0, 1.0, 0.55))

func _fade() -> float:
	# 每幕开头淡入、结尾淡出（返回 0~1 的文本/元素透明度）
	var fin: float = clampf(_time / 0.8, 0.0, 1.0)
	var fout: float = 1.0
	if _scene < DURATIONS.size() - 1:
		fout = clampf((DURATIONS[_scene] - _time) / 0.8, 0.0, 1.0)
	return minf(fin, fout)

func _draw_stars() -> void:
	for s in _stars:
		var tw: float = 0.4 + 0.6 * absf(sin(_time * 2.0 + float(s["phase"])))
		draw_circle(Vector2(float(s["x"]), float(s["y"])), float(s["size"]), Color(1.0, 1.0, 1.0, 0.3 + tw * 0.5))

# ---- 幕 1：飞船核心破碎，舱内恢复平静 ----
func _draw_scene_core() -> void:
	# 深色舱室
	draw_rect(Rect2(0.0, 0.0, 960.0, 540.0), Color(0.04, 0.03, 0.10))
	draw_rect(Rect2(0.0, 0.0, 960.0, 60.0), Color(0.06, 0.05, 0.14))
	draw_rect(Rect2(0.0, 480.0, 960.0, 60.0), Color(0.06, 0.05, 0.14))
	# 霓虹灯带
	draw_rect(Rect2(0.0, 58.0, 960.0, 3.0), Color(0.2, 1.0, 0.95, 0.6))
	draw_rect(Rect2(0.0, 478.0, 960.0, 3.0), Color(1.0, 0.25, 0.65, 0.6))
	# 破碎的核心：碎片从中心飞散
	var prog: float = clampf(_time / 3.0, 0.0, 1.0)
	var cx: float = 480.0
	var cy: float = 250.0
	# 核心光晕收缩
	var glow: float = maxf(0.0, 1.0 - prog) * (0.5 + 0.5 * sin(_time * 8.0))
	draw_circle(Vector2(cx, cy), 60.0 * (1.0 - prog * 0.5), Color(1.0, 0.25, 0.30, 0.18 * glow))
	for i in range(12):
		var a: float = float(i) / 12.0 * TAU
		var dist: float = prog * 260.0
		var fx: float = cx + cos(a) * dist
		var fy: float = cy + sin(a) * dist
		var c: Color = Color(0.25, 1.0, 0.95) if i % 2 == 0 else Color(1.0, 0.25, 0.65)
		draw_colored_polygon(PackedVector2Array([
			Vector2(fx + cos(a) * 12.0, fy + sin(a) * 12.0),
			Vector2(fx + cos(a + 1.6) * 8.0, fy + sin(a + 1.6) * 8.0),
			Vector2(fx - cos(a) * 6.0, fy - sin(a) * 6.0),
		]), Color(c.r, c.g, c.b, 0.55 * (1.0 - prog * 0.6)))
	# 小林酱（小狐狸）站在前景中间
	draw_set_transform(Vector2(480.0, 430.0), 0.0, Vector2(1.1, 1.1))
	_draw_fox(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

# ---- 幕 2：外星朋友现身 ----
func _draw_scene_meet() -> void:
	# 柔和的飞船舱室，暖色灯光
	draw_rect(Rect2(0.0, 0.0, 960.0, 540.0), Color(0.10, 0.08, 0.20))
	draw_rect(Rect2(0.0, 400.0, 960.0, 140.0), Color(0.14, 0.12, 0.26))
	draw_rect(Rect2(0.0, 398.0, 960.0, 4.0), Color(0.4, 1.0, 0.9, 0.5))
	# 舷窗外星空（舷窗位于右侧 640~700 区域）
	for s in _stars:
		var tw: float = 0.5 + 0.5 * absf(sin(_time * 2.0 + float(s["phase"])))
		var sx: float = float(s["x"])
		var sy: float = float(s["y"])
		var wx: float = 640.0 + fmod(absf(sx), 60.0)
		var wy: float = 90.0 + fmod(absf(sy), 120.0)
		draw_circle(Vector2(wx, wy), 1.5, Color(1.0, 1.0, 1.0, 0.5 + tw * 0.4))
	# 小林酱（左侧）
	draw_set_transform(Vector2(340.0, 400.0), 0.0, Vector2(1.0, 1.0))
	_draw_fox(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# 外星朋友（右侧，从幕后淡入并轻轻跳动）
	var appear: float = clampf((_time - 0.8) / 1.0, 0.0, 1.0)
	var hop: float = absf(sin(_time * 3.0)) * 8.0 * appear
	draw_set_transform(Vector2(620.0, 400.0 - hop), 0.0, Vector2(appear, appear))
	_draw_alien(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# 中间的友好爱心
	if _time > 2.0:
		for h in _hearts:
			if h["x"] > 380.0 and h["x"] < 580.0:
				var a: float = 0.4 + 0.4 * sin(_time * 3.0 + float(h["phase"]))
				_draw_heart(Vector2(float(h["x"]), float(h["y"])), 6.0, Color(1.0, 0.5, 0.7, a))

# ---- 幕 3：星海同行 ----
func _draw_scene_voyage() -> void:
	# 飞船驶入星海
	draw_rect(Rect2(0.0, 0.0, 960.0, 540.0), Color(0.02, 0.02, 0.09))
	# 星云
	for i in range(4):
		var nx: float = 200.0 + float(i) * 220.0 - _time * 12.0
		var c: Color = Color(0.4, 0.2, 0.7, 0.10) if i % 2 == 0 else Color(0.2, 0.5, 0.8, 0.10)
		draw_circle(Vector2(nx, 180.0 + float(i % 2) * 90.0), 90.0, c)
	# 领航的飞船剪影（向右飞）
	var sx: float = 300.0 + _time * 26.0
	var sy: float = 200.0 + sin(_time * 1.5) * 10.0
	draw_colored_polygon(PackedVector2Array([
		Vector2(sx - 60, sy), Vector2(sx - 24, sy - 16), Vector2(sx + 36, sy - 12),
		Vector2(sx + 56, sy), Vector2(sx + 36, sy + 12), Vector2(sx - 24, sy + 16),
	]), Color(0.32, 0.38, 0.52))
	draw_circle(Vector2(sx - 12, sy), 12.0, Color(0.25, 1.0, 0.95, 0.65))
	draw_circle(Vector2(sx - 12, sy), 6.0, Color(1.0, 1.0, 1.0, 0.8))
	# 尾焰
	draw_colored_polygon(PackedVector2Array([
		Vector2(sx - 60, sy - 6), Vector2(sx - 60, sy + 6),
		Vector2(sx - 100 - sin(_time * 10.0) * 10.0, sy),
	]), Color(1.0, 0.5, 0.3, 0.6))
	# 舷窗里的小林酱与外星人（并排小头像）
	draw_circle(Vector2(sx - 18, sy - 2), 4.0, Color(0.98, 0.58, 0.18))
	draw_circle(Vector2(sx - 4, sy - 2), 4.0, Color(0.45, 0.9, 0.5))
	# 漂浮爱心
	for h in _hearts:
		_draw_heart(Vector2(float(h["x"]), float(h["y"])), 5.0, Color(1.0, 0.6, 0.75, 0.5))

# ---- 幕 4：剧终标题卡 ----
func _draw_scene_ending() -> void:
	draw_rect(Rect2(0.0, 0.0, 960.0, 540.0), Color(0.03, 0.03, 0.10))
	_draw_stars()
	# 中央奖杯/王冠
	var pulse: float = 0.5 + 0.5 * sin(_time * 3.0)
	draw_circle(Vector2(480.0, 200.0), 70.0, Color(1.0, 0.85, 0.3, 0.10 + pulse * 0.08))
	draw_colored_polygon(PackedVector2Array([
		Vector2(430, 180), Vector2(445, 220), Vector2(480, 236),
		Vector2(515, 220), Vector2(530, 180), Vector2(505, 200),
		Vector2(480, 168), Vector2(455, 200),
	]), Color(1.0, 0.82, 0.28))
	# 分数
	if _font != null:
		draw_string(_font, Vector2(0.0, 300.0), I18n.t("🏆 通关得分  %d") % GameConfig.final_score,
			HORIZONTAL_ALIGNMENT_CENTER, 960.0, 30, Color(1.0, 0.92, 0.5))
		draw_string(_font, Vector2(0.0, 344.0), I18n.t("最高连击  x%d") % GameConfig.final_combo,
			HORIZONTAL_ALIGNMENT_CENTER, 960.0, 20, Color(0.8, 0.95, 1.0, 0.9))
	# 小狐狸与外星人在底部挥手
	draw_set_transform(Vector2(400.0, 470.0), 0.0, Vector2(0.6, 0.6))
	_draw_fox(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	draw_set_transform(Vector2(560.0, 480.0), 0.0, Vector2(0.6, 0.6))
	_draw_alien(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

# ---- 幕 5：THE END 定格 ----
func _draw_scene_theend() -> void:
	draw_rect(Rect2(0.0, 0.0, 960.0, 540.0), Color(0.02, 0.02, 0.07))
	_draw_stars()
	var pulse: float = 0.5 + 0.5 * sin(_time * 2.0)
	if _font != null:
		draw_string(_font, Vector2(0.0, 240.0), "THE END", HORIZONTAL_ALIGNMENT_CENTER, 960.0, 82,
			Color(1.0, 0.9, 0.45).lerp(Color(1.0, 1.0, 0.8), pulse))
		draw_string(_font, Vector2(0.0, 320.0), I18n.t("剧 终"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 34, Color(1.0, 1.0, 1.0, 0.9))
		draw_string(_font, Vector2(0.0, 390.0), I18n.t("谢谢你陪小林酱走完这段冒险 ♥"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 20, Color(0.9, 0.9, 1.0, 0.85))
		var blink: float = 0.5 + 0.5 * sin(_time * 4.0)
		draw_string(_font, Vector2(0.0, 470.0), I18n.t("按任意键回到开始画面"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 17,
			Color(1.0, 1.0, 1.0, 0.4 + blink * 0.5))

# ---- 字幕 ----
func _draw_caption() -> void:
	if _font == null:
		return
	var texts: Array[String] = [
		I18n.t("赛博之眼熄灭了，飞船核心终于恢复平静……"),
		I18n.t("驾驶飞船的外星人走了出来——它并没有恶意，只是想交个朋友。"),
		I18n.t("小林酱坐上飞船，和外星朋友一起驶向星海。"),
		I18n.t("穿越十六关的冒险，此刻画上句号。"),
		"",
	]
	if _scene >= texts.size():
		return
	var text: String = texts[_scene]
	if text == "":
		return
	var a: float = _fade() * 0.95
	var y: float = 478.0
	draw_rect(Rect2(120.0, y - 34.0, 720.0, 40.0), Color(0.0, 0.0, 0.0, 0.55 * a))
	draw_string(_font, Vector2(120.0, y), text, HORIZONTAL_ALIGNMENT_CENTER, 720.0, 20,
		Color(1.0, 1.0, 1.0, a))

# ---- 小狐狸（小林酱的伙伴）----
func _draw_fox(pos: Vector2) -> void:
	var t := pos
	var orange := Color(0.98, 0.58, 0.18)
	var dark := Color(0.55, 0.25, 0.08)
	var cream := Color(1.0, 0.92, 0.75)
	var bounce := absf(sin(_time * 3.0)) * 5.0
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(26, 10 - bounce), t + Vector2(62, -6 - bounce),
		t + Vector2(58, -30 - bounce), t + Vector2(24, -14 - bounce),
	]), orange)
	draw_circle(t + Vector2(60, -22 - bounce), 12.0, cream)
	draw_circle(t + Vector2(0, -6 - bounce), 30.0, orange)
	draw_circle(t + Vector2(0, 14 - bounce), 26.0, cream)
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(-26, -30 - bounce), t + Vector2(-20, -62 - bounce), t + Vector2(-2, -36 - bounce),
	]), orange)
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(4, -36 - bounce), t + Vector2(20, -62 - bounce), t + Vector2(26, -28 - bounce),
	]), orange)
	draw_circle(t + Vector2(0, -22 - bounce), 28.0, orange)
	draw_circle(t + Vector2(0, -10 - bounce), 18.0, cream)
	draw_circle(t + Vector2(-11, -24 - bounce), 4.0, dark)
	draw_circle(t + Vector2(11, -24 - bounce), 4.0, dark)
	draw_circle(t + Vector2(-19, -14 - bounce), 4.0, Color(1.0, 0.5, 0.5, 0.5))
	draw_circle(t + Vector2(19, -14 - bounce), 4.0, Color(1.0, 0.5, 0.5, 0.5))
	draw_circle(t + Vector2(0, -9 - bounce), 3.5, dark)
	# 粉色蝴蝶结
	var by: float = -50.0 - bounce
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(-4, by), t + Vector2(-20, by - 10), t + Vector2(-20, by + 10),
	]), Color(1.0, 0.42, 0.62))
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(4, by), t + Vector2(20, by - 10), t + Vector2(20, by + 10),
	]), Color(1.0, 0.42, 0.62))
	draw_circle(t + Vector2(0, by), 5.0, Color(1.0, 0.25, 0.5))

# ---- 外星朋友 ----
func _draw_alien(pos: Vector2) -> void:
	var t := pos
	var green := Color(0.42, 0.9, 0.5)
	var dark := Color(0.08, 0.18, 0.10)
	# 身体
	draw_circle(t + Vector2(0, 4), 26.0, green)
	draw_circle(t + Vector2(0, 16), 20.0, green.lightened(0.1))
	# 大眼睛
	draw_circle(t + Vector2(-10, -2), 11.0, Color(1.0, 1.0, 1.0))
	draw_circle(t + Vector2(10, -2), 11.0, Color(1.0, 1.0, 1.0))
	draw_circle(t + Vector2(-9, -1), 6.0, dark)
	draw_circle(t + Vector2(11, -1), 6.0, dark)
	draw_circle(t + Vector2(-11, -3), 2.0, Color.WHITE)
	draw_circle(t + Vector2(9, -3), 2.0, Color.WHITE)
	# 微笑
	draw_arc(t + Vector2(0, 10), 8.0, 0.2, PI - 0.2, 10, dark, 2.0)
	# 触角
	draw_line(t + Vector2(-12, -22), t + Vector2(-18, -44), green, 3.0)
	draw_line(t + Vector2(12, -22), t + Vector2(18, -44), green, 3.0)
	draw_circle(t + Vector2(-18, -46), 5.0, Color(1.0, 0.4, 0.7))
	draw_circle(t + Vector2(18, -46), 5.0, Color(0.3, 1.0, 0.95))

# ---- 爱心 ----
func _draw_heart(pos: Vector2, size: float, color: Color) -> void:
	draw_circle(pos + Vector2(-size * 0.4, -size * 0.3), size * 0.5, color)
	draw_circle(pos + Vector2(size * 0.4, -size * 0.3), size * 0.5, color)
	draw_colored_polygon(PackedVector2Array([
		pos + Vector2(-size, -size * 0.1),
		pos + Vector2(size, -size * 0.1),
		pos + Vector2(0, size),
	]), color)

func _unhandled_input(event: InputEvent) -> void:
	# 播放中：任意键/点击跳到下一幕；剧终后：回到开始画面
	var pressed: bool = false
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_L:
			return
		pressed = true
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		pressed = true
	if not pressed:
		return
	if _scene >= DURATIONS.size() - 1:
		get_tree().change_scene_to_file(START_SCENE)
	else:
		_next_scene()
