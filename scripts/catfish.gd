extends "res://scripts/creature_boss.gd"

## 第九关（湖泊）最终 Boss：湖中巨鲶
## 灰褐大鱼、长胡须、大嘴、金色眼睛。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var body := Color(0.42, 0.48, 0.42)
	var belly := Color(0.66, 0.70, 0.60)
	var dark := Color(0.26, 0.32, 0.28)
	if _hurt_flash > 0.0:
		body = body.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)

	# 尾鳍（右侧）
	draw_colored_polygon(PackedVector2Array([
		Vector2(24, 4), Vector2(52, -20 + sin(t * 6.0) * 6.0),
		Vector2(44, 4), Vector2(52, 28 + sin(t * 6.0) * 6.0),
	]), dark)
	# 身体（椭圆）
	draw_circle(Vector2(0, 4), 30.0, body)
	draw_circle(Vector2(-4, 12), 22.0, belly)
	# 背鳍
	draw_colored_polygon(PackedVector2Array([
		Vector2(-8, -22), Vector2(4, -42), Vector2(16, -20),
	]), dark)
	# 大嘴（左侧）
	draw_colored_polygon(PackedVector2Array([
		Vector2(-28, 4), Vector2(-44, 10), Vector2(-28, 18),
	]), dark)
	# 胡须（摆动）
	for k in range(2):
		var wy: float = 12.0 + float(k) * 6.0
		draw_line(Vector2(-34, wy), Vector2(-58, wy + 10.0 + sin(t * 4.0 + float(k)) * 5.0), Color(0.80, 0.82, 0.70), 2.0)
	# 眼睛（金色）
	draw_circle(Vector2(-18, -8), 5.0, Color(1.0, 0.85, 0.3))
	draw_circle(Vector2(-18, -8), 2.2, Color(0.1, 0.08, 0.05))
	# 斑点
	for k in range(3):
		draw_circle(Vector2(2.0 + float(k) * 9.0, -4.0 + float(k % 2) * 8.0), 2.6, dark)
	draw_hp_dots(-48.0)
