extends "res://scripts/creature_boss.gd"

## 第六关（雪山）最终 Boss：雪人怪
## 白毛蓬松、冰蓝脸、犄角、红眼。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var fur := Color(0.90, 0.94, 0.98)
	var shade := Color(0.70, 0.80, 0.88)
	var ice := Color(0.45, 0.78, 0.95)
	if _hurt_flash > 0.0:
		fur = fur.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)

	# 蓬松身体（多圆簇）
	for p in [Vector2(-14, 10), Vector2(10, 12), Vector2(0, 24), Vector2(-20, 22), Vector2(20, 22)]:
		draw_circle(p, 15.0, shade)
	draw_rect(Rect2(-22, -12, 44, 34), fur)
	draw_circle(Vector2(0, -10), 24.0, fur)
	# 手臂
	draw_circle(Vector2(-30, 8 + sin(t * 4.0) * 3.0), 11.0, fur)
	draw_circle(Vector2(30, 8 - sin(t * 4.0) * 3.0), 11.0, fur)

	# 头
	draw_circle(Vector2(-4, -20), 22.0, fur)
	# 冰蓝脸盘
	draw_circle(Vector2(-8, -16), 13.0, ice)
	# 犄角
	draw_colored_polygon(PackedVector2Array([Vector2(-20, -34), Vector2(-26, -54), Vector2(-12, -38)]), shade)
	draw_colored_polygon(PackedVector2Array([Vector2(8, -34), Vector2(16, -54), Vector2(18, -34)]), shade)
	# 红色眼睛
	draw_circle(Vector2(-14, -19), 4.5, Color(0.1, 0.05, 0.08))
	draw_circle(Vector2(-2, -19), 4.5, Color(0.1, 0.05, 0.08))
	draw_circle(Vector2(-14, -19), 2.6, Color(1.0, 0.25, 0.3))
	draw_circle(Vector2(-2, -19), 2.6, Color(1.0, 0.25, 0.3))
	# 嘴与獠牙
	draw_line(Vector2(-14, -8), Vector2(-2, -8), shade, 2.0)
	draw_colored_polygon(PackedVector2Array([Vector2(-12, -8), Vector2(-9, -1), Vector2(-7, -8)]), Color.WHITE)
	draw_colored_polygon(PackedVector2Array([Vector2(-7, -8), Vector2(-4, -1), Vector2(-2, -8)]), Color.WHITE)
	draw_hp_dots(-62.0)
