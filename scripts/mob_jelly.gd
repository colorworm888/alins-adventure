extends "res://scripts/creature_mob.gd"

## 海洋普通敌人：水母（缓慢漂浮、伞盖脉动），半透明紫粉。
func motion(delta: float) -> void:
	position.y = _base_y - 40.0 + sin(_time * 1.8 + _phase) * 26.0
func _draw() -> void:
	var t: float = _time
	var pulse: float = 1.0 + sin(t * 4.0) * 0.12
	var cap := Color(0.75, 0.55, 0.92, 0.85)
	var glow := Color(0.92, 0.78, 1.0, 0.6)
	# 触须（摆动）
	for k in range(5):
		var tx: float = -12.0 + float(k) * 6.0
		var sway: float = sin(t * 3.0 + float(k)) * 5.0
		draw_line(Vector2(tx, 6), Vector2(tx + sway, 26.0 + float(k % 2) * 6.0), Color(0.85, 0.65, 0.95, 0.7), 2.0)
	# 伞盖
	draw_circle(Vector2(0, 0), 18.0 * pulse, cap)
	draw_arc(Vector2(0, 0), 18.0 * pulse, PI, TAU, 16, glow, 3.0)
	draw_circle(Vector2(0, -3), 9.0 * pulse, glow)
	# 内核光点
	draw_circle(Vector2(0, -2), 4.0, Color(1.0, 0.95, 1.0, 0.9))
