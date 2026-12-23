extends "res://scripts/creature_boss.gd"

## 第八关（沙漠）最终 Boss：沙虫
## 棕黄分节虫身、血盆大口、尖牙，从沙中钻出。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var body := Color(0.72, 0.52, 0.28)
	var light := Color(0.88, 0.70, 0.40)
	var dark := Color(0.45, 0.30, 0.16)
	if _hurt_flash > 0.0:
		body = body.lerp(Color(1.0, 0.4, 0.4), _hurt_flash)

	# 分节身体（向右延伸的环）
	for k in range(5):
		var sx: float = 8.0 + float(k) * 13.0
		var sy: float = 10.0 + sin(t * 3.0 + float(k) * 0.8) * 6.0
		var r: float = 22.0 - float(k) * 3.0
		draw_circle(Vector2(sx, sy), r, body)
		draw_arc(Vector2(sx, sy), r * 0.8, 0.0, TAU, 12, dark, 2.0)
	# 环节高光
	for k in range(4):
		draw_circle(Vector2(12.0 + float(k) * 13.0, 4.0 + sin(t * 3.0 + float(k) * 0.8) * 6.0), 3.0, light)

	# 大口（朝左张开的血盆大口）
	var open: float = 14.0 + absf(sin(t * 4.0)) * 8.0
	draw_circle(Vector2(-8, 4), 28.0, body)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-10, 4), Vector2(-40, 4 - open), Vector2(-52, 4), Vector2(-40, 4 + open),
	]), dark)
	# 牙（上下两排）
	for k in range(4):
		var tx: float = -22.0 - float(k) * 8.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(tx, 4 - open * 0.7), Vector2(tx + 3, 4 - open * 0.3), Vector2(tx + 6, 4 - open * 0.7),
		]), Color(0.98, 0.94, 0.82))
		draw_colored_polygon(PackedVector2Array([
			Vector2(tx, 4 + open * 0.7), Vector2(tx + 3, 4 + open * 0.3), Vector2(tx + 6, 4 + open * 0.7),
		]), Color(0.98, 0.94, 0.82))
	# 眼睛
	draw_circle(Vector2(-14, -18), 4.5, Color(1.0, 0.85, 0.2))
	draw_circle(Vector2(-14, -18), 2.0, Color(0.2, 0.1, 0.05))
	draw_hp_dots(-42.0)
