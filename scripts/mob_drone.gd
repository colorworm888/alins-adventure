extends "res://scripts/creature_mob.gd"

## 第十二关（飞船内部）普通敌人：激光巡逻无人机
## 悬浮在半空，红色扫描眼闪烁，机身有霓虹青光与旋翼，缓慢上下漂移。

func motion(delta: float) -> void:
	# 贴着中上部悬浮，缓慢正弦漂移
	position.y = _base_y - 40.0 + sin(_time * 2.2 + _phase) * 26.0

func _draw() -> void:
	var t: float = _time
	var cyan := Color(0.25, 1.0, 0.95)
	var red := Color(1.0, 0.30, 0.35)
	var metal := Color(0.18, 0.22, 0.32)
	# 旋翼（旋转模糊）
	var spin := t * 18.0
	for side in [-1.0, 1.0]:
		var rx: float = side * 20.0
		draw_line(Vector2(rx - 12.0, -14.0 + sin(spin) * 2.0), Vector2(rx + 12.0, -14.0 - sin(spin) * 2.0),
			Color(0.6, 0.9, 1.0, 0.5), 2.0)
		draw_circle(Vector2(rx, -12.0), 4.0, metal)
	# 机身（六边形）
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, -6), Vector2(-10, -16), Vector2(10, -16), Vector2(16, -6),
		Vector2(10, 12), Vector2(-10, 12),
	]), metal)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-10, -14), Vector2(10, -14), Vector2(6, -4), Vector2(-6, -4),
	]), Color(0.30, 0.38, 0.52))
	# 霓虹描边
	draw_arc(Vector2(0, -2), 17.0, 0.0, TAU, 16, Color(cyan.r, cyan.g, cyan.b, 0.6), 1.5)
	# 红色扫描眼（闪烁）
	var eye_on: float = 0.5 + 0.5 * sin(t * 5.0 + _phase)
	draw_circle(Vector2(0, 0), 7.0, Color(red.r, red.g, red.b, 0.25 + eye_on * 0.35))
	draw_circle(Vector2(0, 0), 4.0, Color(red.r, red.g, red.b, 0.6 + eye_on * 0.4))
	# 扫描光束
	draw_colored_polygon(PackedVector2Array([
		Vector2(-3, 8), Vector2(3, 8), Vector2(10, 34), Vector2(-10, 34),
	]), Color(red.r, red.g, red.b, 0.10 + eye_on * 0.08))
	# 底部推进器光
	draw_circle(Vector2(-6, 14), 3.0, Color(cyan.r, cyan.g, cyan.b, 0.7))
	draw_circle(Vector2(6, 14), 3.0, Color(cyan.r, cyan.g, cyan.b, 0.7))
