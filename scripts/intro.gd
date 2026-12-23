extends Control

## 启动进入动画：小林酱大冒险的开场
## 分幕自动播放（星空降临 → 标题浮现 → 关卡剪影快闪 → 小狐狸登场 → 出发），
## 任意键/点击跳过，节目结束后自动进入开始画面。

const START_SCENE := "res://scenes/start_screen.tscn"

# 每幕时长（秒）；最后一幕为等待玩家按键/自动进入
const DURATIONS: Array[float] = [2.6, 2.8, 3.4, 2.6, 2.2]

var _time: float = 0.0
var _scene: int = 0
var _font: Font = null
var _bgm: Node = null
var _audio: Node = null
var _stars: Array[Dictionary] = []
var _done: bool = false
var _skipped: bool = false

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_font = ThemeDB.fallback_font
	randomize()
	_bgm = get_tree().get_first_node_in_group("bgm_manager")
	_audio = get_tree().get_first_node_in_group("audio_manager")
	if _bgm:
		_bgm.call("play", "intro", 1.2)
	for i in range(110):
		_stars.append({"x": randf_range(0.0, 960.0), "y": randf_range(0.0, 540.0),
			"size": randf_range(0.8, 2.8), "phase": randf_range(0.0, TAU),
			"speed": randf_range(6.0, 20.0)})

func _process(delta: float) -> void:
	_time += delta
	for s in _stars:
		s["x"] = float(s["x"]) - float(s["speed"]) * delta
		if float(s["x"]) < -4.0:
			s["x"] = 964.0
			s["y"] = randf_range(0.0, 540.0)
	if not _done and _scene < DURATIONS.size() - 1 and _time >= DURATIONS[_scene]:
		_next_scene()
	# 最后一幕自动进入
	if not _done and _scene == DURATIONS.size() - 1 and _time >= DURATIONS[_scene]:
		_finish()
	queue_redraw()

func _next_scene() -> void:
	_scene += 1
	_time = 0.0
	if _audio:
		_audio.call("play_star")

func _finish() -> void:
	if _done:
		return
	_done = true
	get_tree().change_scene_to_file(START_SCENE)

func _draw() -> void:
	# 深空渐变背景
	var bands := 40
	var band_h := 540.0 / bands
	for i in range(bands):
		var t := float(i) / float(bands - 1)
		var c := Color(0.03, 0.02, 0.12).lerp(Color(0.16, 0.10, 0.34), t)
		draw_rect(Rect2(0.0, float(i) * band_h, 960.0, band_h + 2.0), c)
	# 星空
	for s in _stars:
		var tw: float = 0.4 + 0.6 * absf(sin(_time * 3.0 + float(s["phase"])))
		draw_circle(Vector2(float(s["x"]), float(s["y"])), float(s["size"]) * tw,
			Color(1.0, 0.96, 0.82, 0.4 + tw * 0.5))

	match _scene:
		0:
			_draw_scene_stars()
		1:
			_draw_scene_title()
		2:
			_draw_scene_montage()
		3:
			_draw_scene_fox()
		_:
			_draw_scene_go()

	# 顶部“跳过”提示（全程显示）
	if _font != null and not _done:
		draw_string(_font, Vector2(0.0, 32.0), I18n.t("按任意键跳过  ›"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 15, Color(1.0, 1.0, 1.0, 0.55))

# ---------- 第一幕：星门降临 ----------
func _draw_scene_stars() -> void:
	var p: float = clampf(_time / DURATIONS[0], 0.0, 1.0)
	# 中心旋转光环
	var cx: float = 480.0
	var cy: float = 270.0
	var a: float = p * TAU * 1.5
	for i in range(3):
		var rr: float = 60.0 + float(i) * 44.0 + p * 40.0
		draw_arc(Vector2(cx, cy), rr, a + float(i), a + float(i) + PI * 1.2, 40,
			Color(0.6, 0.85, 1.0, 0.25 + p * 0.2), 3.0)
	draw_circle(Vector2(cx, cy), 18.0 + sin(_time * 6.0) * 4.0, Color(1.0, 0.95, 0.7, 0.85))
	if _font != null:
		var alpha: float = clampf((p - 0.35) / 0.4, 0.0, 1.0)
		draw_string(_font, Vector2(0.0, 430.0), I18n.t("✦  一段关于勇气与友谊的冒险  ✦"),
			HORIZONTAL_ALIGNMENT_CENTER, 960.0, 22, Color(1.0, 0.92, 0.7, alpha))

# ---------- 第二幕：标题浮现 ----------
func _draw_scene_title() -> void:
	var p: float = clampf(_time / DURATIONS[1], 0.0, 1.0)
	if _font == null:
		return
	var rise: float = (1.0 - clampf(p / 0.5, 0.0, 1.0)) * 90.0
	var scale: float = 0.7 + 0.3 * clampf(p / 0.5, 0.0, 1.0)
	var bob: float = sin(_time * 2.0) * 4.0
	draw_set_transform(Vector2(480.0, 250.0 + rise + bob), 0.0, Vector2(scale, scale))
	var title_size: int = 62 if I18n.is_en() else 78
	draw_string(_font, Vector2(-360.0, 0.0), I18n.t("小林酱大冒险"), HORIZONTAL_ALIGNMENT_CENTER, 720.0, title_size, Color(1.0, 0.9, 0.35))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# 副标题
	var alpha: float = clampf((p - 0.3) / 0.4, 0.0, 1.0)
	draw_string(_font, Vector2(0.0, 330.0 + rise), I18n.t("十六关奇幻闯关之旅"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 26, Color(1.0, 1.0, 1.0, alpha))
	# 星光点缀
	for i in range(6):
		var a: float = _time * 1.5 + float(i) * TAU / 6.0
		draw_circle(Vector2(480.0 + cos(a) * 300.0, 250.0 + sin(a) * 120.0), 3.0, Color(1.0, 0.9, 0.5, 0.8))

# ---------- 第三幕：关卡剪影快闪 ----------
func _draw_scene_montage() -> void:
	if _font == null:
		return
	draw_string(_font, Vector2(0.0, 120.0), I18n.t("穿越十六个奇妙世界"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 28, Color(1.0, 0.92, 0.7, 0.9))
	var names: Array[String] = GameConfig.LEVEL_NAMES
	var emojis: Array[String] = GameConfig.LEVEL_EMOJIS
	var per: float = DURATIONS[2] / float(maxi(names.size(), 1))
	var idx: int = clampi(int(_time / per), 0, maxi(names.size() - 1, 0))
	var flash: float = 1.0 - clampf((_time - float(idx) * per) / per, 0.0, 1.0)
	var name: String = I18n.t(names[idx]) if idx < names.size() else I18n.t("冒险")
	var emoji: String = emojis[idx] if idx < emojis.size() else "⭐"
	# 当前关卡大字
	var sc: float = 1.0 + (1.0 - flash) * 0.25
	draw_set_transform(Vector2(480.0, 300.0), 0.0, Vector2(sc, sc))
	draw_string(_font, Vector2(-300.0, 0.0), emoji, HORIZONTAL_ALIGNMENT_CENTER, 600.0, 90, Color(1.0, 1.0, 1.0, 0.85 + flash * 0.15))
	draw_string(_font, Vector2(-300.0, 90.0), I18n.t("第 %d 关 · %s") % [idx + 1, name], HORIZONTAL_ALIGNMENT_CENTER, 600.0, 32, Color(1.0, 0.9, 0.55, 0.9))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# 进度点
	var cols: float = float(names.size())
	for i in range(names.size()):
		var px: float = 480.0 - 300.0 + float(i) * (600.0 / maxf(cols - 1.0, 1.0))
		var col: Color = Color(1.0, 0.85, 0.4) if i <= idx else Color(0.4, 0.4, 0.55, 0.5)
		draw_circle(Vector2(px, 410.0), 3.5 if i == idx else 2.5, col)

# ---------- 第四幕：小狐狸登场 ----------
func _draw_scene_fox() -> void:
	var p: float = clampf(_time / DURATIONS[3], 0.0, 1.0)
	var fx: float = -80.0 + p * 620.0
	draw_set_transform(Vector2(fx, 300.0), 0.0, Vector2(1.5, 1.5))
	_draw_fox(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if _font != null:
		var alpha: float = clampf((p - 0.3) / 0.4, 0.0, 1.0)
		draw_string(_font, Vector2(0.0, 440.0), I18n.t("和小狐狸一起，出发吧！"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 26, Color(1.0, 0.92, 0.75, alpha))

# ---------- 第五幕：出发 ----------
func _draw_scene_go() -> void:
	if _font == null:
		return
	var pulse: float = 0.5 + 0.5 * sin(_time * 5.0)
	draw_string(_font, Vector2(0.0, 250.0), I18n.t("准备就绪"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 42, Color(1.0, 0.92, 0.6, 0.85))
	draw_string(_font, Vector2(0.0, 320.0), I18n.t("按任意键开始  ▶"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 26,
		Color(1.0, 0.8, 0.4).lerp(Color(1.0, 1.0, 0.85), pulse))

# ---------- 绘制小狐狸（带蝴蝶结） ----------
func _draw_fox(pos: Vector2) -> void:
	var t: Vector2 = pos
	var orange := Color(0.98, 0.58, 0.18)
	var dark := Color(0.55, 0.25, 0.08)
	var cream := Color(1.0, 0.92, 0.75)
	var bounce: float = absf(sin(_time * 6.0)) * 8.0
	# 尾巴
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(26, 10 - bounce), t + Vector2(62, -6 - bounce),
		t + Vector2(58, -30 - bounce), t + Vector2(24, -14 - bounce),
	]), orange)
	draw_circle(t + Vector2(60, -22 - bounce), 12.0, cream)
	# 身体与肚皮
	draw_circle(t + Vector2(0, -6 - bounce), 30.0, orange)
	draw_circle(t + Vector2(0, 14 - bounce), 26.0, cream)
	# 耳朵
	draw_colored_polygon(PackedVector2Array([t + Vector2(-26, -30 - bounce), t + Vector2(-20, -62 - bounce), t + Vector2(-2, -36 - bounce)]), orange)
	draw_colored_polygon(PackedVector2Array([t + Vector2(4, -36 - bounce), t + Vector2(20, -62 - bounce), t + Vector2(26, -28 - bounce)]), orange)
	# 脸
	draw_circle(t + Vector2(0, -22 - bounce), 28.0, orange)
	draw_circle(t + Vector2(0, -10 - bounce), 18.0, cream)
	var blink: bool = fmod(_time, 3.4) > 3.2
	if blink:
		draw_line(t + Vector2(-15, -24 - bounce), t + Vector2(-6, -24 - bounce), dark, 2.5)
		draw_line(t + Vector2(6, -24 - bounce), t + Vector2(15, -24 - bounce), dark, 2.5)
	else:
		draw_circle(t + Vector2(-11, -24 - bounce), 4.0, dark)
		draw_circle(t + Vector2(11, -24 - bounce), 4.0, dark)
	draw_circle(t + Vector2(-19, -14 - bounce), 4.0, Color(1.0, 0.5, 0.5, 0.5))
	draw_circle(t + Vector2(19, -14 - bounce), 4.0, Color(1.0, 0.5, 0.5, 0.5))
	draw_circle(t + Vector2(0, -9 - bounce), 3.5, dark)
	# 蝴蝶结
	var by: float = -50.0 - bounce
	draw_colored_polygon(PackedVector2Array([t + Vector2(-4, by), t + Vector2(-20, by - 10), t + Vector2(-20, by + 10)]), Color(1.0, 0.42, 0.62))
	draw_colored_polygon(PackedVector2Array([t + Vector2(4, by), t + Vector2(20, by - 10), t + Vector2(20, by + 10)]), Color(1.0, 0.42, 0.62))
	draw_circle(t + Vector2(0, by), 5.0, Color(1.0, 0.25, 0.5))

func _unhandled_input(event: InputEvent) -> void:
	if _done:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_L:
			return
		_skip_or_finish()
	elif event is InputEventMouseButton and event.pressed:
		_skip_or_finish()

func _skip_or_finish() -> void:
	if _scene < DURATIONS.size() - 1:
		_scene = DURATIONS.size() - 1
		_time = 0.0
		if _audio:
			_audio.call("play_star")
	else:
		_finish()
