extends "res://scripts/creature_boss.gd"

## 第十二关（飞船内部）最终 Boss：飞船核心 AI「赛博之眼」
## 悬浮的机械核心，外围三层旋转霓虹环、中央红色单眼、顶部电子触角，赛博朋克风格。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var cyan := Color(0.25, 1.0, 0.95)
	var pink := Color(1.0, 0.25, 0.65)
	var purple := Color(0.65, 0.35, 1.0)
	var metal := Color(0.14, 0.17, 0.26)
	var red := Color(1.0, 0.25, 0.30)
	if _hurt_flash > 0.0:
		metal = metal.lerp(Color(1.0, 0.5, 0.5), _hurt_flash)

	# 外层旋转霓虹环（三层，不同方向/速度）
	for k in range(3):
		var a0: float = t * (0.8 + float(k) * 0.4) * (1.0 if k % 2 == 0 else -1.0)
		var c: Color = cyan if k == 0 else (pink if k == 1 else purple)
		var r: float = 40.0 + float(k) * 7.0
		draw_arc(Vector2(0, -4), r, a0, a0 + 2.2, 18, Color(c.r, c.g, c.b, 0.65), 2.5)
		draw_arc(Vector2(0, -4), r, a0 + PI, a0 + PI + 1.6, 16, Color(c.r, c.g, c.b, 0.4), 2.0)
		# 环上节点
		for j in range(4):
			var a: float = a0 + float(j) * TAU / 4.0
			var nx: float = cos(a) * r
			var ny: float = -4.0 + sin(a) * r
			draw_circle(Vector2(nx, ny), 3.0, Color(c.r, c.g, c.b, 0.9))

	# 机械外壳（八边形）
	var shell := PackedVector2Array()
	for i in range(8):
		var a: float = float(i) / 8.0 * TAU + PI / 8.0
		shell.append(Vector2(cos(a) * 32.0, -4.0 + sin(a) * 32.0))
	draw_colored_polygon(shell, metal)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-20, -20), Vector2(20, -20), Vector2(14, -4), Vector2(-14, -4),
	]), Color(0.26, 0.32, 0.46))
	# 外壳霓虹描边
	draw_arc(Vector2(0, -4), 32.0, 0.0, TAU, 24, Color(cyan.r, cyan.g, cyan.b, 0.5), 2.0)

	# 中央赛博之眼
	var eye_pulse: float = 0.6 + 0.4 * sin(t * 4.0)
	draw_circle(Vector2(0, -4), 18.0, Color(red.r, red.g, red.b, 0.18 * eye_pulse))
	draw_circle(Vector2(0, -4), 13.0, Color(red.r, red.g, red.b, 0.35 + eye_pulse * 0.25))
	draw_circle(Vector2(0, -4), 8.0, Color(1.0, 0.35, 0.35, 0.9))
	draw_circle(Vector2(0, -4), 4.0, Color(1.0, 0.95, 0.85))
	# 眼好坏死光扫描线
	draw_line(Vector2(0, 14), Vector2(0, 46), Color(red.r, red.g, red.b, 0.25 * eye_pulse), 3.0)

	# 顶部电子触角
	for side in [-1.0, 1.0]:
		var ax: float = side * 16.0
		draw_line(Vector2(ax, -30), Vector2(ax + side * 8.0, -50), metal, 3.0)
		draw_circle(Vector2(ax + side * 8.0, -52), 4.0, Color(pink.r, pink.g, pink.b, 0.8))

	# 底部悬浮推进光
	draw_circle(Vector2(0, 30), 9.0, Color(cyan.r, cyan.g, cyan.b, 0.20 + 0.10 * sin(t * 6.0)))
	draw_circle(Vector2(0, 28), 4.0, Color(cyan.r, cyan.g, cyan.b, 0.7))

	# 血点（霓虹青）
	draw_hp_dots(-66.0, cyan)
