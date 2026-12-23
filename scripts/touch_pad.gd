extends Control

## 触屏按键绘制与输入层。
## 由 Godot GUI 系统自动完成屏幕坐标 → 控件局部坐标的变换，
## 因此无论横屏宽高比（16:9 / 18:9 / 20:9）如何拉伸都不会错位。

var on_touch: Callable = Callable()       # (event: InputEvent, button_index: int) -> void
var on_draw_pad: Callable = Callable()    # () -> void
var get_buttons: Callable = Callable()    # () -> Array[Dictionary]

func _gui_input(event: InputEvent) -> void:
	if not (event is InputEventScreenTouch or event is InputEventScreenDrag):
		return
	if not get_buttons.is_valid() or not on_touch.is_valid():
		return
	var pos := Vector2.ZERO
	if event is InputEventScreenTouch:
		pos = (event as InputEventScreenTouch).position
	else:
		pos = (event as InputEventScreenDrag).position
	var idx := -1
	var buttons: Array[Dictionary] = get_buttons.call()
	for i in buttons.size():
		var b: Dictionary = buttons[i]
		if pos.distance_to(b["pos"]) <= float(b["r"]) + 8.0:
			idx = i
			break
	on_touch.call(event, idx)
	if idx >= 0:
		accept_event()

func _draw() -> void:
	if on_draw_pad.is_valid():
		on_draw_pad.call()
