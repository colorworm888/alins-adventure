extends "res://scripts/creature_boss.gd"

## 第十四关（梦境星河）最终 Boss：月亮守护者
## 弯月脸 + 环星光环，温和起伏与旋转。3 血（难度覆盖）。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var moon := Color(1.0, 0.94, 0.62)
	var moon_shade := Color(0.92, 0.82, 0.45)
	var eye := Color(0.35, 0.28, 0.18)
	var glow := Color(0.85, 0.75, 1.0)
	if _hurt_flash > 0.0:
		moon = moon.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)

	# 旋转星环
	draw_set_transform(Vector2.ZERO, t * 0.5, Vector2.ONE)
	for i in range(8):
		var a: float = TAU * float(i) / 8.0
		var sx: float = cos(a) * 46.0
		var sy: float = sin(a) * 20.0
		draw_circle(Vector2(sx, sy), 3.0, Color(glow.r, glow.g, glow.b, 0.7))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# 光晕
	draw_circle(Vector2.ZERO, 46.0, Color(1.0, 0.95, 0.7, 0.12))
	# 弯月（用亮圆 + 背景色圆遮出月牙）
	draw_circle(Vector2(0, 0), 36.0, moon)
	draw_circle(Vector2(14, -8), 32.0, Color(0.16, 0.10, 0.32))
	# 月面环形山
	draw_circle(Vector2(-16, 14), 4.0, moon_shade)
	draw_circle(Vector2(-22, -6), 3.0, moon_shade)
	# 眼睛（在月牙亮部）
	draw_circle(Vector2(-14, -8), 2.8, eye)
	draw_circle(Vector2(-8, 6), 2.8, eye)
	# 额头宝石
	draw_circle(Vector2(-26, -14), 4.0, Color(0.6, 0.4, 1.0))
	# 周围小星
	for i in range(4):
		var sa: float = t * 0.8 + float(i) * TAU / 4.0
		var px: float = cos(sa) * (52.0 + sin(t + float(i)) * 4.0)
		var py: float = sin(sa) * 30.0
		draw_circle(Vector2(px, py), 2.0 + sin(t * 3.0 + float(i)) * 0.8, Color(1.0, 0.95, 0.7, 0.85))
	draw_hp_dots(-78.0, Color(1.0, 0.92, 0.6))
