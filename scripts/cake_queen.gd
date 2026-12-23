extends "res://scripts/creature_boss.gd"

## 第十二关（糖果王国）最终 Boss：蛋糕女王
## 三层奶油蛋糕 + 樱桃王冠 + 皇冠，温和起伏。3 血（难度覆盖）。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var cream := Color(1.0, 0.90, 0.93)
	var sponge := Color(0.98, 0.70, 0.78)
	var berry := Color(0.90, 0.20, 0.35)
	var gold := Color(1.0, 0.82, 0.35)
	if _hurt_flash > 0.0:
		cream = cream.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)
		sponge = sponge.lerp(Color(1.0, 0.5, 0.55), _hurt_flash)

	# 底盘（三层蛋糕）
	draw_rect(Rect2(-40, 18, 80, 22), sponge)
	draw_rect(Rect2(-40, 18, 80, 6), cream)
	draw_rect(Rect2(-32, 0, 64, 20), Color(0.98, 0.78, 0.85))
	draw_rect(Rect2(-32, 0, 64, 5), cream)
	draw_rect(Rect2(-24, -16, 48, 18), sponge)
	draw_rect(Rect2(-24, -16, 48, 5), cream)
	# 奶油花边
	for i in range(6):
		var dx: float = -34.0 + float(i) * 13.0
		draw_circle(Vector2(dx, 40.0 + sin(t * 3.0 + float(i)) * 1.5), 5.0, cream)
	# 眼睛 + 腮红
	var eye := Color(0.4, 0.15, 0.25)
	draw_circle(Vector2(-9, -8), 3.0, eye)
	draw_circle(Vector2(9, -8), 3.0, eye)
	draw_circle(Vector2(-16, -2), 4.0, Color(1.0, 0.5, 0.6, 0.7))
	draw_circle(Vector2(16, -2), 4.0, Color(1.0, 0.5, 0.6, 0.7))
	draw_arc(Vector2(0, -4), 4.0, 0.1, PI - 0.1, 8, eye, 1.5)
	# 樱桃王冠
	draw_colored_polygon(PackedVector2Array([
		Vector2(-22, -18), Vector2(-18, -42), Vector2(-8, -28),
		Vector2(0, -50), Vector2(8, -28), Vector2(18, -42), Vector2(22, -18),
	]), gold)
	draw_circle(Vector2(0, -50), 6.0, berry)
	draw_circle(Vector2(-2, -52), 2.0, Color(1.0, 0.8, 0.8))
	draw_hp_dots(-76.0, Color(1.0, 0.45, 0.62))
