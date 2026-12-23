extends "res://scripts/creature_boss.gd"

## 第五关（热带雨林）最终 Boss：森蚺巨蟒
## 翠绿盘绕的巨蛇，黄色斑纹、分叉信子、琥珀竖瞳。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var body := Color(0.24, 0.62, 0.28)
	var light := Color(0.42, 0.80, 0.36)
	var dark := Color(0.12, 0.40, 0.20)
	var belly := Color(0.85, 0.86, 0.45)
	if _hurt_flash > 0.0:
		body = body.lerp(Color(1.0, 0.35, 0.4), _hurt_flash)
		light = light.lerp(Color(1.0, 0.55, 0.55), _hurt_flash)

	# 盘绕的身体（三层椭圆环）
	for k in range(3):
		var ring_y: float = 16.0 - float(k) * 12.0
		var rw: float = 32.0 - float(k) * 4.0
		draw_circle(Vector2(4.0, ring_y), rw, body)
		draw_circle(Vector2(4.0, ring_y), rw * 0.72, light)
		draw_circle(Vector2(4.0, ring_y), rw * 0.42, body)
	# 黄色斑纹
	for k in range(5):
		var ax: float = -18.0 + float(k) * 11.0
		draw_circle(Vector2(ax, 14.0 + sin(t * 3.0 + float(k)) * 2.0), 3.2, belly)

	# 头（朝左，宽三角）
	var head := PackedVector2Array([
		Vector2(-34, -14), Vector2(-6, -26), Vector2(8, -8),
		Vector2(8, 10), Vector2(-6, 26), Vector2(-34, 14),
	])
	draw_colored_polygon(head, light)
	# 下颌（凸四边形，顶点按逆时针排列避免自交）
	draw_colored_polygon(PackedVector2Array([
		Vector2(-34, 8), Vector2(8, 6), Vector2(-6, 18), Vector2(-24, 14),
	]), belly)
	# 眼睛（琥珀竖瞳）
	draw_circle(Vector2(-20, -12), 5.0, Color(1.0, 0.82, 0.25))
	draw_circle(Vector2(-20, -12), 2.2, Color(0.1, 0.08, 0.05))
	draw_circle(Vector2(-6, -16), 5.0, Color(1.0, 0.82, 0.25))
	draw_circle(Vector2(-6, -16), 2.2, Color(0.1, 0.08, 0.05))
	# 分叉信子
	var tongue: float = sin(t * 6.0) * 4.0
	draw_line(Vector2(-34, 4), Vector2(-48, 4 + tongue), Color(1.0, 0.35, 0.5), 2.0)
	draw_line(Vector2(-48, 4 + tongue), Vector2(-54, 0 + tongue), Color(1.0, 0.35, 0.5), 1.5)
	draw_line(Vector2(-48, 4 + tongue), Vector2(-54, 8 + tongue), Color(1.0, 0.35, 0.5), 1.5)
	draw_hp_dots(-40.0)
