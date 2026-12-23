extends "res://scripts/creature_boss.gd"

## 第十一关（太空）最终 Boss：外星飞船
## 银色飞碟、彩色闪烁灯、玻璃舱内绿色外星人。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var metal := Color(0.62, 0.68, 0.78)
	var metal_dark := Color(0.34, 0.40, 0.52)
	var glow := Color(0.35, 1.0, 0.75)
	if _hurt_flash > 0.0:
		metal = metal.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)

	# 飞碟底盘（椭圆）
	draw_circle(Vector2(0, 6), 34.0, metal_dark)
	draw_circle(Vector2(0, 2), 34.0, metal)
	# 底部光束
	var beam: float = 0.7 + 0.3 * sin(t * 5.0)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, 16), Vector2(16, 16), Vector2(30, 52), Vector2(-30, 52),
	]), Color(0.35, 1.0, 0.75, 0.18 * beam))
	# 舷窗彩灯（依次闪烁）
	for k in range(7):
		var a: float = PI + float(k) / 6.0 * PI
		var lx: float = cos(a) * 26.0
		var ly: float = 8.0 + sin(a) * 10.0
		var on: bool = sin(t * 6.0 + float(k)) > 0.0
		var c: Color = Color(1.0, 0.4, 0.4) if k % 3 == 0 else (Color(0.4, 0.7, 1.0) if k % 3 == 1 else Color(1.0, 0.85, 0.3))
		draw_circle(Vector2(lx, ly), 3.2, c if on else c.darkened(0.5))
	# 玻璃舱
	draw_circle(Vector2(0, -12), 20.0, Color(0.55, 0.85, 0.95, 0.55))
	draw_arc(Vector2(0, -12), 20.0, 0.0, TAU, 20, metal, 3.0)
	# 舱内绿色外星人
	draw_circle(Vector2(0, -12), 11.0, Color(0.35, 0.85, 0.45))
	draw_circle(Vector2(-5, -14), 3.0, Color(0.05, 0.05, 0.08))
	draw_circle(Vector2(5, -14), 3.0, Color(0.05, 0.05, 0.08))
	draw_line(Vector2(-4, -6), Vector2(4, -6), Color(0.1, 0.3, 0.15), 1.5)
	# 顶部天线
	draw_line(Vector2(0, -32), Vector2(0, -46), metal, 2.0)
	draw_circle(Vector2(0, -48), 3.0, glow)
	draw_hp_dots(-58.0)
