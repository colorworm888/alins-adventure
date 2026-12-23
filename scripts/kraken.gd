extends "res://scripts/creature_boss.gd"

## 第十关（海洋）最终 Boss：大王乌贼
## 紫红躯体、多条摆动触手、大黄眼。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var body := Color(0.55, 0.28, 0.52)
	var light := Color(0.75, 0.42, 0.68)
	var dark := Color(0.32, 0.16, 0.34)
	if _hurt_flash > 0.0:
		body = body.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)

	# 触手（向右下方摆动）
	for k in range(6):
		var base_y: float = 4.0 + float(k) * 7.0
		var sway: float = sin(t * 4.0 + float(k) * 0.9) * 10.0
		var pts := PackedVector2Array([
			Vector2(14, base_y - 4),
			Vector2(34, base_y + sway),
			Vector2(56, base_y + sway * 1.6 + 6.0),
			Vector2(50, base_y + sway * 1.6 + 12.0),
			Vector2(30, base_y + sway + 4.0),
			Vector2(14, base_y + 4),
		])
		draw_colored_polygon(pts, dark if k % 2 == 0 else body)
	# 吸盘
	for k in range(3):
		draw_circle(Vector2(38.0 + float(k) * 7.0, 12.0 + sin(t * 4.0 + float(k)) * 6.0), 2.2, light)

	# 头（锥形外套膜，尖朝右上）
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, -20), Vector2(16, -34), Vector2(22, 4), Vector2(-16, 20),
	]), body)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, -20), Vector2(0, -40), Vector2(16, -34),
	]), light)
	# 大黄眼
	draw_circle(Vector2(-14, -6), 7.0, Color(1.0, 0.88, 0.3))
	draw_circle(Vector2(-14, -6), 3.0, Color(0.1, 0.05, 0.1))
	draw_circle(Vector2(-6, 6), 5.0, Color(1.0, 0.88, 0.3))
	draw_circle(Vector2(-6, 6), 2.2, Color(0.1, 0.05, 0.1))
	# 喙
	draw_colored_polygon(PackedVector2Array([
		Vector2(-22, 4), Vector2(-30, 8), Vector2(-22, 12),
	]), dark)
	draw_hp_dots(-48.0)
