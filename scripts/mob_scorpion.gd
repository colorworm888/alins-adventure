extends "res://scripts/creature_mob.gd"

## 沙漠普通敌人：沙蝎（横行，尾巴高翘带毒针），棕黄配色。
func motion(delta: float) -> void:
	position.y = _base_y - absf(sin(_time * 2.0 + _phase)) * 5.0
func _draw() -> void:
	var t: float = _time
	var body := Color(0.78, 0.55, 0.25)
	var dark := Color(0.50, 0.32, 0.13)
	# 腿
	for k in range(3):
		var lx: float = -10.0 + float(k) * 10.0
		var sway: float = sin(t * 9.0 + float(k)) * 3.0
		draw_line(Vector2(lx, 4), Vector2(lx - 6, 14 + sway), dark, 2.0)
		draw_line(Vector2(lx, 4), Vector2(lx + 6, 14 - sway), dark, 2.0)
	# 身体（分节）
	draw_circle(Vector2(0, 2), 13.0, body)
	draw_circle(Vector2(8, 2), 9.0, dark)
	# 螯钳（前方两只）
	draw_colored_polygon(PackedVector2Array([Vector2(-12, -2), Vector2(-24, -8), Vector2(-28, -2), Vector2(-16, 4)]), body)
	draw_colored_polygon(PackedVector2Array([Vector2(-12, 6), Vector2(-24, 12), Vector2(-28, 6), Vector2(-16, 2)]), body)
	# 高翘的尾巴 + 毒针
	var tail_pts := PackedVector2Array([
		Vector2(10, 0), Vector2(20, -10), Vector2(24, -24), Vector2(16, -32),
	])
	for i in range(tail_pts.size() - 1):
		draw_line(tail_pts[i], tail_pts[i + 1], dark, 4.0)
	draw_colored_polygon(PackedVector2Array([Vector2(16, -32), Vector2(12, -42), Vector2(20, -38)]), Color(0.3, 0.85, 0.4))
	# 眼
	draw_circle(Vector2(-5, -4), 2.0, Color(0.1, 0.05, 0.05))
