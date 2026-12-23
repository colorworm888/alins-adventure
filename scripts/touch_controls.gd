extends Node

## 横屏触屏虚拟按键
## 左侧：◀ / ▶ 移动；右侧：↑ 跳跃；右上：暂停 / 语言 / 重试 / 音效
## 通过 Input.action_press / action_release 注入 ui_left / ui_right / ui_up，
## 使既有键盘逻辑无需改动即可在 Android 上操作。

const TOUCH_PAD_SCRIPT = preload("res://scripts/touch_pad.gd")

var _layer: CanvasLayer = null
var _pad: Control = null
var _font: Font = null
var _saw_touch: bool = false
var _force_show: bool = false
var _muted: bool = false
var _pointer_button: Dictionary = {}   # pointer_index -> button index
var _button_pointer: Dictionary = {}   # button index -> pointer_index

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_force_show = OS.has_environment("TOUCH_TEST")
	_layer = CanvasLayer.new()
	_layer.layer = 100
	_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_layer)
	_pad = TOUCH_PAD_SCRIPT.new()
	_pad.set_anchors_preset(Control.PRESET_FULL_RECT)
	_pad.mouse_filter = Control.MOUSE_FILTER_STOP
	_pad.process_mode = Node.PROCESS_MODE_ALWAYS
	_pad.on_touch = _on_pad_touch
	_pad.on_draw_pad = _draw_pad
	_pad.get_buttons = _buttons
	_layer.add_child(_pad)
	_font = ThemeDB.fallback_font
	var master_idx := AudioServer.get_bus_index("Master")
	if master_idx >= 0:
		_muted = AudioServer.is_bus_mute(master_idx)
	_process(0.0)

func _process(_delta: float) -> void:
	if get_tree().paused:
		_release_all()
	var enabled := _is_enabled()
	if _pad.visible != enabled:
		_pad.visible = enabled
		if not enabled:
			_release_all()
	if enabled:
		_pad.queue_redraw()

func _buttons() -> Array[Dictionary]:
	var sz := _pad.size if _pad != null else Vector2.ZERO
	if sz.x < 100.0 or sz.y < 100.0:
		sz = get_viewport().get_visible_rect().size
	var bottom_edge: float = sz.y - 62.0
	var top_y: float = 150.0
	var lang_icon: String = "EN" if I18n.is_en() else "中"
	return [
		# 左侧方向区
		{"pos": Vector2(78.0, bottom_edge - 44.0), "r": 44.0, "label": "◀", "sub": "", "action": "ui_left", "func": ""},
		{"pos": Vector2(190.0, bottom_edge - 44.0), "r": 44.0, "label": "▶", "sub": "", "action": "ui_right", "func": ""},
		# 右侧跳跃区（主操作键，更大）
		{"pos": Vector2(sz.x - 108.0, bottom_edge - 56.0), "r": 56.0, "label": "↑", "sub": "跳跃", "action": "ui_up", "func": ""},
		# 右上功能键
		{"pos": Vector2(sz.x - 40.0, top_y), "r": 23.0, "label": "Ⅱ", "sub": "暂停", "action": "", "func": "pause"},
		{"pos": Vector2(sz.x - 96.0, top_y), "r": 23.0, "label": lang_icon, "sub": "语言", "action": "", "func": "lang"},
		{"pos": Vector2(sz.x - 152.0, top_y), "r": 23.0, "label": "↻", "sub": "重试", "action": "", "func": "retry"},
		{"pos": Vector2(sz.x - 208.0, top_y), "r": 23.0, "label": "♪" if not _muted else "×", "sub": "音效", "action": "", "func": "mute"},
	]

func _is_enabled() -> bool:
	if not (_force_show or OS.has_feature("mobile") or OS.has_feature("android") or _saw_touch):
		return false
	if get_tree().paused:
		return false
	var scene := get_tree().current_scene
	if scene == null or not scene.has_node("Player"):
		return false
	for panel_path in ["HUD/GameOverPanel", "HUD/RetryPanel", "HUD/LevelClearPanel"]:
		var panel := scene.get_node_or_null(panel_path)
		if panel != null and panel.visible:
			return false
	return true

func _unhandled_input(event: InputEvent) -> void:
	# 兜底：即使初始不可见，首次触摸后也能激活虚拟按键
	if event is InputEventScreenTouch or event is InputEventScreenDrag:
		_saw_touch = true
	# 若设备关闭了「触摸模拟鼠标」，为各界面补发一次点击，保证开始/选关/结算可点
	if event is InputEventScreenTouch and (event as InputEventScreenTouch).pressed:
		if not Input.is_emulating_mouse_from_touch():
			call_deferred("_inject_click", (event as InputEventScreenTouch).position)

func _inject_click(pos: Vector2) -> void:
	var mb := InputEventMouseButton.new()
	mb.pressed = true
	mb.button_index = MOUSE_BUTTON_LEFT
	mb.position = pos
	Input.parse_input_event(mb)

func _on_pad_touch(event: InputEvent, idx: int) -> void:
	_saw_touch = true
	if not _is_enabled():
		return
	var pointer: int = -1
	if event is InputEventScreenTouch:
		pointer = (event as InputEventScreenTouch).index
	elif event is InputEventScreenDrag:
		pointer = (event as InputEventScreenDrag).index
	if pointer < 0:
		return
	if event is InputEventScreenTouch and not (event as InputEventScreenTouch).pressed:
		_release_pointer(pointer)
		return
	_assign(pointer, idx)

func _assign(pointer: int, btn: int) -> void:
	var old: int = int(_pointer_button.get(pointer, -1))
	if old == btn:
		return
	_release_pointer(pointer)
	if btn < 0:
		return
	var buttons := _buttons()
	_pointer_button[pointer] = btn
	_button_pointer[btn] = pointer
	var action: String = str(buttons[btn]["action"])
	if action != "":
		Input.action_press(action)
	else:
		var fn: String = str(buttons[btn]["func"])
		_trigger_func(fn)

func _trigger_func(fn: String) -> void:
	var scene := get_tree().current_scene
	match fn:
		"pause":
			if scene != null and scene.has_method("_open_pause"):
				scene.call("_open_pause")
		"lang":
			I18n.toggle()
		"retry":
			if scene != null and scene.has_method("retry_level"):
				scene.call("retry_level")
		"mute":
			var master_idx := AudioServer.get_bus_index("Master")
			if master_idx >= 0:
				_muted = not AudioServer.is_bus_mute(master_idx)
				AudioServer.set_bus_mute(master_idx, _muted)

func _release_pointer(pointer: int) -> void:
	if not _pointer_button.has(pointer):
		return
	var btn: int = int(_pointer_button[pointer])
	_pointer_button.erase(pointer)
	if int(_button_pointer.get(btn, -1)) == pointer:
		_button_pointer.erase(btn)
		var action: String = str(_buttons()[btn]["action"])
		if action != "":
			Input.action_release(action)

func _release_all() -> void:
	for p in _pointer_button.keys():
		_release_pointer(int(p))

func _draw_pad() -> void:
	if not _is_enabled():
		return
	var pressed: Dictionary = {}
	for b in _button_pointer.keys():
		pressed[int(b)] = true
	var buttons := _buttons()
	for i in buttons.size():
		var b: Dictionary = buttons[i]
		var center: Vector2 = b["pos"]
		var radius: float = float(b["r"])
		var is_pressed: bool = pressed.has(i)
		var is_main: bool = i < 3
		var bg := Color(0.06, 0.10, 0.18, 0.82 if is_pressed else 0.68)
		var border := Color(1.0, 0.86, 0.42, 1.0 if is_pressed else 0.85)
		var icon_alpha: float = 1.0 if is_pressed else 0.95
		_pad.draw_circle(center, radius, bg)
		_pad.draw_arc(center, radius, 0.0, TAU, 48, border, 3.0 if is_main else 2.0, true)
		if _font:
			var label: String = str(b["label"])
			var size: float = (38.0 if is_main else 20.0)
			if i == 2:
				size = 48.0
			var text_w: float = _font.get_string_size(label, HORIZONTAL_ALIGNMENT_CENTER, -1, size).x
			_pad.draw_string(_font, center - Vector2(text_w * 0.5, -size * 0.34), label, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color(1, 1, 1, icon_alpha))
			var sub: String = str(b["sub"])
			if sub != "":
				var sub_size: float = 13.0 if is_main else 10.0
				var sub_w: float = _font.get_string_size(sub, HORIZONTAL_ALIGNMENT_CENTER, -1, sub_size).x
				var sub_y: float = center.y + radius - (6.0 if is_main else 2.0)
				_pad.draw_string(_font, Vector2(center.x - sub_w * 0.5, sub_y), sub, HORIZONTAL_ALIGNMENT_LEFT, -1, sub_size, Color(1.0, 0.93, 0.72, 0.95))
