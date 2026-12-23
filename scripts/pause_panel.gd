extends Control

## 游戏内暂停面板：Esc 打开/关闭，暂停时仍可交互；支持中英双语与 L 键切换
signal resume_requested
signal restart_requested
signal quit_requested

var _font: Font = null
var _time: float = 0.0
var _cursor: int = 0
var _rects: Array[Rect2] = []

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	process_mode = Node.PROCESS_MODE_ALWAYS
	_font = ThemeDB.fallback_font
	_build_layout()
	hide()

func _build_layout() -> void:
	_rects = [
		Rect2(340.0, 232.0, 280.0, 46.0),
		Rect2(340.0, 288.0, 280.0, 46.0),
		Rect2(340.0, 344.0, 280.0, 46.0),
	]

func _process(delta: float) -> void:
	if visible:
		_time += delta
		queue_redraw()

func _draw() -> void:
	# 半透明暗幕
	draw_rect(Rect2(0.0, 0.0, 960.0, 540.0), Color(0.02, 0.05, 0.10, 0.70))
	# 主面板
	var panel := Rect2(300.0, 110.0, 360.0, 348.0)
	draw_rect(panel, Color(0.07, 0.15, 0.25, 0.97))
	draw_rect(panel, Color(0.55, 0.85, 1.0), false, 2.0)

	if _font == null:
		return

	draw_string(_font, Vector2(300.0, 166.0), I18n.t("游戏暂停"), HORIZONTAL_ALIGNMENT_CENTER, 360.0,
		32 if I18n.is_en() else 36, Color(1.0, 0.92, 0.45))
	draw_string(_font, Vector2(300.0, 198.0), I18n.t("按 Esc 继续冒险"), HORIZONTAL_ALIGNMENT_CENTER, 360.0,
		15, Color(0.85, 0.92, 1.0, 0.85))

	var labels: Array[String] = [
		I18n.t("▶ 继续游戏"),
		I18n.t("↻ 重新开始"),
		I18n.t("🏠 返回开始画面"),
	]
	var colors: Array[Color] = [
		Color(0.40, 0.85, 0.55),
		Color(0.45, 0.72, 1.0),
		Color(1.0, 0.62, 0.52),
	]
	for i in range(_rects.size()):
		var selected: bool = _cursor == i
		var r: Rect2 = _rects[i]
		var c: Color = colors[i]
		draw_rect(r, Color(c.r, c.g, c.b, 0.92) if selected else Color(0.12, 0.22, 0.34, 0.92))
		draw_rect(r, c if selected else Color(1.0, 1.0, 1.0, 0.3), false, 2.0 if selected else 1.0)
		var baseline: float = r.position.y + r.size.y / 2.0 + 8.0
		draw_string(_font, Vector2(r.position.x, baseline), labels[i], HORIZONTAL_ALIGNMENT_CENTER, r.size.x,
			20, Color(0.06, 0.14, 0.22) if selected else Color(1.0, 1.0, 1.0, 0.92))

	draw_string(_font, Vector2(0.0, 432.0),
		I18n.t("↑↓ 选择 · 空格/回车 确认 · Esc 继续 · L 切换语言"),
		HORIZONTAL_ALIGNMENT_CENTER, 960.0, 11 if I18n.is_en() else 14, Color(1.0, 1.0, 1.0, 0.8))

func open_pause() -> void:
	_cursor = 0
	show()
	queue_redraw()

func _activate() -> void:
	match _cursor:
		0:
			resume_requested.emit()
		1:
			restart_requested.emit()
		2:
			quit_requested.emit()

func _unhandled_input(event: InputEvent) -> void:
	if not visible or not is_inside_tree():
		return
	var vp := get_viewport()
	if vp == null:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_ESCAPE:
				vp.set_input_as_handled()
				resume_requested.emit()
			KEY_UP:
				_cursor = maxi(0, _cursor - 1)
				vp.set_input_as_handled()
			KEY_DOWN:
				_cursor = mini(_rects.size() - 1, _cursor + 1)
				vp.set_input_as_handled()
			KEY_SPACE, KEY_ENTER:
				vp.set_input_as_handled()
				_activate()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var p := (event as InputEventMouseButton).position
		for i in range(_rects.size()):
			if _rects[i].has_point(p):
				_cursor = i
				vp.set_input_as_handled()
				_activate()
				return
