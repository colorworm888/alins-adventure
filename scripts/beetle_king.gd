extends "res://scripts/creature_boss.gd"

## 第十一关（昆虫王国）最终 Boss：独角仙王
## 深棕甲壳 + 金色大角 + 复眼，温和起伏。3 血（难度覆盖）。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var shell := Color(0.32, 0.18, 0.10)
	var shell_hi := Color(0.52, 0.30, 0.14)
	var gold := Color(1.0, 0.78, 0.28)
	var dark := Color(0.10, 0.06, 0.05)
	if _hurt_flash > 0.0:
		shell = shell.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)
		shell_hi = shell_hi.lerp(Color(1.0, 0.6, 0.6), _hurt_flash)

	# 六条腿（摆动）
	for k in range(3):
		var ly: float = 2.0 + float(k) * 12.0
		var sw: float = sin(t * 5.0 + float(k)) * 5.0
		draw_line(Vector2(-20, ly), Vector2(-40, ly + 10 + sw), dark, 4.0)
		draw_line(Vector2(20, ly), Vector2(40, ly + 10 - sw), dark, 4.0)
	# 甲壳（椭圆 + 高光）
	draw_circle(Vector2(0, 8), 32.0, shell)
	draw_circle(Vector2(-8, 0), 22.0, shell_hi)
	draw_line(Vector2(0, -6), Vector2(0, 34), dark, 2.0)
	# 头部
	draw_circle(Vector2(0, -20), 22.0, shell)
	# 复眼
	draw_circle(Vector2(-13, -26), 7.0, dark)
	draw_circle(Vector2(13, -26), 7.0, dark)
	draw_circle(Vector2(-14, -27), 2.4, Color(1.0, 0.9, 0.6))
	draw_circle(Vector2(12, -27), 2.4, Color(1.0, 0.9, 0.6))
	# 标志性金色大角（Y 形）
	draw_colored_polygon(PackedVector2Array([
		Vector2(-5, -34), Vector2(-16, -62), Vector2(-22, -80),
		Vector2(-12, -70), Vector2(-2, -50), Vector2(0, -40),
	]), gold)
	draw_colored_polygon(PackedVector2Array([
		Vector2(5, -34), Vector2(16, -62), Vector2(22, -80),
		Vector2(12, -70), Vector2(2, -50), Vector2(0, -40),
	]), gold)
	# 角尖分叉
	draw_colored_polygon(PackedVector2Array([
		Vector2(-22, -80), Vector2(-30, -92), Vector2(-16, -84),
	]), gold)
	draw_colored_polygon(PackedVector2Array([
		Vector2(22, -80), Vector2(30, -92), Vector2(16, -84),
	]), gold)
	# 王冠小标记
	draw_circle(Vector2(0, -44), 3.5, Color(0.35, 0.95, 0.65))
	draw_hp_dots(-104.0, Color(1.0, 0.78, 0.28))
