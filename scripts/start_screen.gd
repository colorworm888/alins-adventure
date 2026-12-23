extends Control

## 游戏开始画面（小林酱大冒险）：标题 + 历史最高分 + 难度选择 + 选关入口 + 开始按钮
## 选关已独立成界面，本页只保留一个「关卡选择」入口，页面更清爽
## 键盘：↑↓ 切换区域，←→ 选择，空格/回车 确认；鼠标点击亦可

signal start_pressed

const MAIN_SCENE := "res://scenes/main.tscn"
const LEVEL_SELECT_SCENE := "res://scenes/level_select.tscn"
const SAVE_PATH: String = "user://leaderboard.json"

var _time: float = 0.0
var _font: Font = null
var _focus: int = 0            # 0 难度区 / 1 选关入口 / 2 开始按钮
var difficulty: int = 0        # 0 简单 / 1 普通 / 2 困难
var level: int = 0             # 起始关卡 0~11
var high_score: int = 0

var _diff_rects: Array[Rect2] = []
var _level_rect: Rect2 = Rect2()
var _start_rect: Rect2 = Rect2()
var _lang_rect: Rect2 = Rect2(756.0, 14.0, 188.0, 30.0)

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_font = ThemeDB.fallback_font
	# 从全局配置读回上次选择（从选关界面返回时保持一致）
	difficulty = clampi(GameConfig.difficulty, 0, 2)
	level = clampi(GameConfig.start_level, 0, GameConfig.level_count() - 1)
	high_score = _load_high_score()
	_build_layout()
	var bgm := get_tree().get_first_node_in_group("bgm_manager")
	if bgm:
		bgm.call("play", "grassland")

func _build_layout() -> void:
	_diff_rects.clear()
	# 难度三按钮（居中，紧凑）
	var dw := 172.0
	var dg := 28.0
	var dx := (960.0 - (dw * 3.0 + dg * 2.0)) / 2.0
	for i in range(3):
		_diff_rects.append(Rect2(dx + float(i) * (dw + dg), 206.0, dw, 44.0))
	# 选关入口（单个宽按钮，显示当前关卡）
	_level_rect = Rect2(270.0, 286.0, 420.0, 50.0)
	# 开始按钮
	_start_rect = Rect2(330.0, 362.0, 300.0, 56.0)

func _load_high_score() -> int:
	if not FileAccess.file_exists(SAVE_PATH):
		return 0
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return 0
	var text := file.get_as_text()
	file.close()
	var parsed: Variant = JSON.parse_string(text)
	if parsed is Array:
		var best := 0
		for item in parsed:
			if item is Dictionary:
				best = maxi(best, int(item.get("score", 0)))
		return best
	return 0

func _process(delta: float) -> void:
	_time += delta
	queue_redraw()

func _draw() -> void:
	# 渐变天空
	var bands := 40
	var band_h := 600.0 / bands
	for i in range(bands):
		var t := float(i) / float(bands - 1)
		var c := Color(0.30, 0.55, 0.82).lerp(Color(0.72, 0.90, 0.95), t)
		draw_rect(Rect2(0.0, float(i) * band_h, 960.0, band_h + 2.0), c)

	# 云朵（避开标题区域，放在两侧）
	for i in range(4):
		var cx := fmod(float(i) * 300.0 + _time * 12.0, 1120.0) - 80.0
		var cy := 150.0 + float(i % 2) * 36.0
		if cx > 300.0 and cx < 660.0:
			continue
		_draw_cloud(Vector2(cx, cy), 0.85)

	# 草地
	draw_rect(Rect2(0.0, 478.0, 960.0, 62.0), Color(0.36, 0.68, 0.32))
	for i in range(64):
		var x := float(i) * 15.5
		var h := 10.0 + 7.0 * absf(sin(float(i) * 2.3))
		var sway := sin(_time * 2.0 + float(i) * 0.7) * 4.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - 4, 484), Vector2(x + sway, 484 - h), Vector2(x + 4, 484),
		]), Color(0.16, 0.42, 0.20, 0.7))

	if _font == null:
		return

	# 右上角语言切换按钮（与 L 键等效，标注 L 快捷提示）
	_draw_button(_lang_rect, "🌐 中文（L）" if I18n.is_en() else "🌐 English（L）", false, Color(0.55, 0.85, 1.0), 13)

	# 标题（游戏新名字）
	var bob := sin(_time * 2.0) * 4.0
	var title_size: int = 46 if I18n.is_en() else 58
	draw_string(_font, Vector2(100.0, 62.0 + bob), I18n.t("小林酱大冒险"), HORIZONTAL_ALIGNMENT_CENTER, 760.0, title_size, Color(1.0, 0.92, 0.35))
	var sub_size: int = 16 if I18n.is_en() else 20
	draw_string(_font, Vector2(20.0, 94.0 + bob), I18n.t("— 16 关闯关 · 从草原到梦境星河再到飞船核心 —"), HORIZONTAL_ALIGNMENT_CENTER, 920.0, sub_size, Color(1.0, 1.0, 1.0, 0.95))

	# 历史最高分横幅
	var hs_color := Color(1.0, 0.86, 0.35)
	draw_rect(Rect2(300.0, 110.0, 360.0, 32.0), Color(0.10, 0.22, 0.34, 0.55))
	draw_rect(Rect2(300.0, 110.0, 360.0, 32.0), hs_color, false, 2.0)
	draw_string(_font, Vector2(300.0, 132.0), I18n.t("🏆 历史最高分  %d") % high_score, HORIZONTAL_ALIGNMENT_CENTER, 360.0, 20, hs_color)

	# 难度区
	var diff_active: bool = _focus == 0
	draw_string(_font, Vector2(0.0, 192.0), I18n.t("难度选择") + ("  ◀" if diff_active else ""), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 18,
		Color(1.0, 1.0, 1.0, 1.0) if diff_active else Color(1.0, 1.0, 1.0, 0.7))
	var diff_names := [I18n.t("简单"), I18n.t("普通"), I18n.t("困难")]
	var diff_colors := [Color(0.35, 0.85, 0.45), Color(0.35, 0.65, 1.0), Color(1.0, 0.42, 0.42)]
	for i in range(3):
		var sel: bool = difficulty == i
		_draw_button(_diff_rects[i], diff_names[i], sel, diff_colors[i], 19, diff_active)

	# 选关入口（显示当前关卡 + 进入提示）
	var level_active: bool = _focus == 1
	var level_label := I18n.t("🎯 关卡选择：第 %d 关  %s %s ▶") % [level + 1, GameConfig.level_name(level), GameConfig.level_emoji(level)]
	_draw_button(_level_rect, level_label, level_active, Color(0.45, 0.90, 0.95), 19, true)

	# 开始按钮（呼吸高亮）
	var pulse := 0.5 + 0.5 * absf(sin(_time * 3.0))
	_draw_button(_start_rect, I18n.t("开始游戏 ▶"), true, Color(1.0, 0.75, 0.25).lerp(Color(1.0, 0.92, 0.45), pulse), 26, true)

	# 操作提示（带深色底衬，避免与草地重叠看不清）
	var hint_text: String = I18n.t("↑↓ 切换 · ←→ 选择 · 空格/回车 确认 · 点击进入选关界面") + I18n.t(" · L 切换语言")
	draw_rect(Rect2(70.0, 442.0, 820.0, 22.0), Color(0.10, 0.22, 0.34, 0.55))
	draw_string(_font, Vector2(0.0, 458.0), hint_text, HORIZONTAL_ALIGNMENT_CENTER, 960.0, 13 if I18n.is_en() else 15, Color(1.0, 1.0, 1.0, 0.9))

	# 小狐狸吉祥物（右下角，小林酱的伙伴）
	draw_set_transform(Vector2(884.0, 520.0), 0.0, Vector2(0.42, 0.42))
	_draw_fox(Vector2.ZERO)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_button(rect: Rect2, text: String, selected: bool, color: Color, font_size: int, bright: bool = false) -> void:
	var bg: Color
	if selected:
		bg = Color(color.r, color.g, color.b, 0.92)
	else:
		bg = Color(0.08, 0.18, 0.28, 0.72)
	draw_rect(rect, bg)
	var border := color if selected else Color(1.0, 1.0, 1.0, 0.35)
	draw_rect(rect, border, false, 2.0 if selected else 1.0)
	var fg := Color(0.08, 0.16, 0.24) if selected else Color(1.0, 1.0, 1.0, 0.9)
	var baseline := rect.position.y + rect.size.y / 2.0 + float(font_size) * 0.35
	draw_string(_font, Vector2(rect.position.x, baseline), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, fg)
	# 选中态左侧小三角
	if selected and bright:
		draw_colored_polygon(PackedVector2Array([
			Vector2(rect.position.x - 14.0, rect.position.y + rect.size.y / 2.0 - 6.0),
			Vector2(rect.position.x - 4.0, rect.position.y + rect.size.y / 2.0),
			Vector2(rect.position.x - 14.0, rect.position.y + rect.size.y / 2.0 + 6.0),
		]), color)

func _draw_cloud(pos: Vector2, scale: float) -> void:
	var white := Color(1.0, 1.0, 1.0, 0.9)
	draw_circle(pos + Vector2(0, 8 * scale), 24 * scale, Color(0.88, 0.93, 1.0, 0.75))
	draw_circle(pos, 22 * scale, white)
	draw_circle(pos + Vector2(24 * scale, 8 * scale), 17 * scale, white)
	draw_circle(pos + Vector2(-22 * scale, 8 * scale), 15 * scale, white)
	draw_circle(pos + Vector2(6 * scale, -13 * scale), 19 * scale, white)

func _draw_fox(pos: Vector2) -> void:
	var t := pos
	var orange := Color(0.98, 0.58, 0.18)
	var dark := Color(0.55, 0.25, 0.08)
	var cream := Color(1.0, 0.92, 0.75)
	var bounce := absf(sin(_time * 3.0)) * 6.0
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
	var blink := fmod(_time, 3.6) > 3.4
	if blink:
		draw_line(t + Vector2(-15, -24 - bounce), t + Vector2(-6, -24 - bounce), dark, 2.5)
		draw_line(t + Vector2(6, -24 - bounce), t + Vector2(15, -24 - bounce), dark, 2.5)
	else:
		draw_circle(t + Vector2(-11, -24 - bounce), 4.0, dark)
		draw_circle(t + Vector2(11, -24 - bounce), 4.0, dark)
	draw_circle(t + Vector2(-19, -14 - bounce), 4.0, Color(1.0, 0.5, 0.5, 0.5))
	draw_circle(t + Vector2(19, -14 - bounce), 4.0, Color(1.0, 0.5, 0.5, 0.5))
	draw_circle(t + Vector2(0, -9 - bounce), 3.5, dark)
	# 粉色蝴蝶结（可爱女孩子主题）
	var bow_y := -50.0 - bounce
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(-4, bow_y), t + Vector2(-20, bow_y - 10), t + Vector2(-20, bow_y + 10),
	]), Color(1.0, 0.42, 0.62))
	draw_colored_polygon(PackedVector2Array([
		t + Vector2(4, bow_y), t + Vector2(20, bow_y - 10), t + Vector2(20, bow_y + 10),
	]), Color(1.0, 0.42, 0.62))
	draw_circle(t + Vector2(0, bow_y), 5.0, Color(1.0, 0.25, 0.5))

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_UP:
				_focus = maxi(0, _focus - 1)
			KEY_DOWN:
				_focus = mini(2, _focus + 1)
			KEY_ESCAPE:
				_focus = 0
			KEY_LEFT:
				if _focus == 0:
					difficulty = maxi(0, difficulty - 1)
			KEY_RIGHT:
				if _focus == 0:
					difficulty = mini(2, difficulty + 1)
			KEY_SPACE, KEY_ENTER:
				if _focus == 1:
					_open_level_select()
				else:
					_start_game()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var p := (event as InputEventMouseButton).position
		if _lang_rect.has_point(p):
			I18n.toggle()
			return
		for i in range(_diff_rects.size()):
			if _diff_rects[i].has_point(p):
				difficulty = i
				_focus = 0
				return
		if _level_rect.has_point(p):
			_open_level_select()
			return
		if _start_rect.has_point(p):
			_start_game()

func _open_level_select() -> void:
	GameConfig.difficulty = difficulty
	GameConfig.start_level = level
	get_tree().change_scene_to_file(LEVEL_SELECT_SCENE)

func _start_game() -> void:
	GameConfig.difficulty = difficulty
	GameConfig.start_level = level
	start_pressed.emit()
	get_tree().change_scene_to_file(MAIN_SCENE)