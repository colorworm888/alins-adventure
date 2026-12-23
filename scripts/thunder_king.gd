extends "res://scripts/creature_boss.gd"

## 第十三关（云端天空城）最终 Boss：雷云王
## 深灰雷云 + 闪烁闪电眼 + 王冠，温和起伏。3 血（难度覆盖）。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var dark := Color(0.28, 0.32, 0.46)
	var light := Color(0.55, 0.62, 0.78)
	var bolt := Color(1.0, 0.92, 0.35)
	var gold := Color(1.0, 0.78, 0.30)
	if _hurt_flash > 0.0:
		dark = dark.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)
		light = light.lerp(Color(1.0, 0.6, 0.6), _hurt_flash)

	# 云身
	draw_circle(Vector2(-24, 8), 22.0, dark)
	draw_circle(Vector2(24, 8), 22.0, dark)
	draw_circle(Vector2(-10, -8), 26.0, dark)
	draw_circle(Vector2(12, -10), 24.0, dark)
	draw_circle(Vector2(0, 14), 26.0, light)
	# 闪电眼（间歇发光）
	var flash: float = 0.5 + 0.5 * absf(sin(t * 4.0))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, -14), Vector2(-9, -6), Vector2(-15, -6), Vector2(-8, 2),
		Vector2(-2, -8), Vector2(-9, -8), Vector2(-4, -14),
	]), Color(bolt.r, bolt.g, bolt.b, 0.5 + flash * 0.5))
	draw_colored_polygon(PackedVector2Array([
		Vector2(16, -14), Vector2(9, -6), Vector2(15, -6), Vector2(8, 2),
		Vector2(2, -8), Vector2(9, -8), Vector2(4, -14),
	]), Color(bolt.r, bolt.g, bolt.b, 0.5 + flash * 0.5))
	# 嘴
	draw_arc(Vector2(0, 6), 8.0, 0.2, PI - 0.2, 10, Color(0.15, 0.18, 0.28), 2.0)
	# 王冠
	draw_colored_polygon(PackedVector2Array([
		Vector2(-24, -26), Vector2(-20, -48), Vector2(-8, -34),
		Vector2(0, -56), Vector2(8, -34), Vector2(20, -48), Vector2(24, -26),
	]), gold)
	draw_circle(Vector2(0, -56), 4.0, Color(0.9, 0.3, 0.4))
	# 周围小闪电
	var ex: float = 44.0 + sin(t * 6.0) * 6.0
	draw_line(Vector2(ex, -18), Vector2(ex - 6, -6), Color(bolt.r, bolt.g, bolt.b, 0.5 + flash * 0.5), 2.5)
	draw_line(Vector2(-ex, -12), Vector2(-ex + 6, 0), Color(bolt.r, bolt.g, bolt.b, 0.5 + flash * 0.5), 2.5)
	draw_hp_dots(-78.0, Color(1.0, 0.9, 0.4))
