extends Control

## 独立选关界面：4×4 网格展示 16 关，键盘/鼠标选择后返回开始画面
## 由开始画面的「关卡选择」入口进入，选择写入 GameConfig.start_level

const START_SCENE := "res://scenes/start_screen.tscn"
const COLS: int = 4
const ROWS: int = 4

var _time: float = 0.0
var _font: Font = null
var _cursor: int = 0            # 网格光标索引 0~15
var _selected: int = 0          # 当前已选关卡
var _cards: Array[Rect2] = []
var _back_rect: Rect2 = Rect2()

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_font = ThemeDB.fallback_font
	_selected = clampi(GameConfig.start_level, 0, GameConfig.level_count() - 1)
	_cursor = _selected
	_build_layout()

func _build_layout() -> void:
	_cards.clear()
	var cw := 190.0
	var ch := 70.0
	var gap_x := 18.0
	var gap_y := 7.0
	var total_w := float(COLS) * cw + float(COLS - 1) * gap_x
	var x0 := (960.0 - total_w) / 2.0
	var y0 := 122.0
	for r in range(ROWS):
		for c in range(COLS):
			var i: int = r * COLS + c
			if i >= GameConfig.level_count():
				break
			_cards.append(Rect2(x0 + float(c) * (cw + gap_x), y0 + float(r) * (ch + gap_y), cw, ch))
	_back_rect = Rect2(380.0, 458.0, 200.0, 40.0)

func _process(delta: float) -> void:
	_time += delta
	queue_redraw()

func _draw() -> void:
	# 渐变背景（深蓝紫，和赛博朋克最终关呼应一点）
	var bands := 40
	var band_h := 540.0 / bands
	for i in range(bands):
		var t := float(i) / float(bands - 1)
		var c := Color(0.08, 0.12, 0.26).lerp(Color(0.20, 0.30, 0.55), t)
		draw_rect(Rect2(0.0, float(i) * band_h, 960.0, band_h + 2.0), c)

	# 装饰星光
	for i in range(30):
		var sx := fmod(float(i) * 137.0 + sin(_time * 0.5 + float(i)) * 12.0, 960.0)
		var sy := fmod(float(i) * 83.0, 440.0) + 20.0
		var tw := 0.4 + 0.6 * absf(sin(_time * 2.0 + float(i)))
		draw_circle(Vector2(sx, sy), 1.4 + tw, Color(1.0, 1.0, 1.0, 0.25 + tw * 0.4))

	if _font == null:
		return

	# 标题
	draw_string(_font, Vector2(0.0, 62.0), I18n.t("选择关卡"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 46, Color(1.0, 0.92, 0.45))
	draw_string(_font, Vector2(0.0, 96.0), I18n.t("小林酱大冒险 · 选择从第几关开始"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 18, Color(1.0, 1.0, 1.0, 0.85))

	# 关卡卡片
	for i in range(_cards.size()):
		var rect: Rect2 = _cards[i]
		var is_cursor: bool = i == _cursor
		var is_selected: bool = i == _selected
		var pulse := 0.5 + 0.5 * sin(_time * 4.0)
		# 卡片底色
		var bg := Color(0.10, 0.18, 0.32, 0.92)
		if is_selected:
			bg = Color(0.16, 0.42, 0.34, 0.95)
		elif is_cursor:
			bg = Color(0.18, 0.30, 0.52, 0.95)
		draw_rect(rect, bg)
		# 边框
		var border := Color(1.0, 1.0, 1.0, 0.25)
		if is_selected:
			border = Color(0.45, 1.0, 0.65).lerp(Color(1.0, 1.0, 0.5), pulse)
		elif is_cursor:
			border = Color(0.5, 0.85, 1.0)
		draw_rect(rect, border, false, 3.0 if (is_cursor or is_selected) else 1.0)
		# emoji + 关卡号 + 名称
		var emoji: String = GameConfig.level_emoji(i)
		var name: String = GameConfig.level_name(i)
		draw_string(_font, Vector2(rect.position.x, rect.position.y + 27.0), emoji, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 22, Color(1.0, 1.0, 1.0))
		draw_string(_font, Vector2(rect.position.x, rect.position.y + 48.0), I18n.t("第 %d 关") % (i + 1), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 13, Color(1.0, 0.9, 0.6, 0.9))
		draw_string(_font, Vector2(rect.position.x, rect.position.y + 65.0), name, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 15, Color(1.0, 1.0, 1.0, 0.95))
		# 已选标记
		if is_selected:
			draw_string(_font, Vector2(rect.position.x + rect.size.x - 34.0, rect.position.y + 21.0), "✓", HORIZONTAL_ALIGNMENT_CENTER, 24.0, 19, Color(0.6, 1.0, 0.6))

	# 当前选择说明
	var info := I18n.t("已选：第 %d 关  %s %s") % [_selected + 1, GameConfig.level_emoji(_selected), GameConfig.level_name(_selected)]
	draw_rect(Rect2(240.0, 430.0, 480.0, 24.0), Color(0.05, 0.10, 0.20, 0.6))
	draw_string(_font, Vector2(240.0, 447.0), info, HORIZONTAL_ALIGNMENT_CENTER, 480.0, 17, Color(1.0, 0.92, 0.5))

	# 返回按钮
	_draw_button(_back_rect, I18n.t("返回 ◀"), false, Color(0.75, 0.80, 0.92), 18)

	# 操作提示
	draw_string(_font, Vector2(0.0, 530.0), I18n.t("↑↓←→ 移动光标 · 空格/回车 确认 · Esc 返回 · 也可直接点击卡片"), HORIZONTAL_ALIGNMENT_CENTER, 960.0, 14, Color(1.0, 1.0, 1.0, 0.75))

func _draw_button(rect: Rect2, text: String, selected: bool, color: Color, font_size: int) -> void:
	var bg := Color(0.10, 0.18, 0.30, 0.9) if not selected else Color(color.r, color.g, color.b, 0.9)
	draw_rect(rect, bg)
	draw_rect(rect, Color(1.0, 1.0, 1.0, 0.4) if not selected else color, false, 1.5)
	var baseline := rect.position.y + rect.size.y / 2.0 + float(font_size) * 0.35
	draw_string(_font, Vector2(rect.position.x, baseline), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, Color(1.0, 1.0, 1.0, 0.9))

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_LEFT:
				_cursor = (_cursor - 1 + _cards.size()) % _cards.size()
			KEY_RIGHT:
				_cursor = (_cursor + 1) % _cards.size()
			KEY_UP:
				_cursor = (_cursor - COLS + _cards.size()) % _cards.size()
			KEY_DOWN:
				_cursor = (_cursor + COLS) % _cards.size()
			KEY_SPACE, KEY_ENTER:
				_confirm(_cursor)
			KEY_ESCAPE:
				_back()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var p := (event as InputEventMouseButton).position
		for i in range(_cards.size()):
			if _cards[i].has_point(p):
				_confirm(i)
				return
		if _back_rect.has_point(p):
			_back()

func _confirm(index: int) -> void:
	if index < 0 or index >= _cards.size():
		return
	_selected = index
	GameConfig.start_level = index
	_back()

func _back() -> void:
	GameConfig.start_level = _selected
	get_tree().change_scene_to_file(START_SCENE)