extends "res://scripts/creature_boss.gd"

## 第七关（南极洲）最终 Boss：帝企鹅王
## 黑白企鹅、金色王冠、橙色喙、挺着肚子。3 血。

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_size, scale_size))
	var t: float = _time
	var black := Color(0.12, 0.15, 0.22)
	var white := Color(0.96, 0.97, 0.99)
	var gold := Color(1.0, 0.82, 0.25)
	var orange := Color(1.0, 0.58, 0.18)
	if _hurt_flash > 0.0:
		black = black.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)

	# 身体（黑背白腹）
	draw_circle(Vector2(0, 6), 30.0, black)
	draw_circle(Vector2(-6, 8), 24.0, white)
	# 翅膀（随节奏摆动）
	var flap: float = sin(t * 5.0) * 8.0
	draw_colored_polygon(PackedVector2Array([
		Vector2(16, -2), Vector2(40, 12 + flap), Vector2(18, 24),
	]), black)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-18, -2), Vector2(-40, 12 - flap), Vector2(-16, 24),
	]), black)
	# 脚
	draw_colored_polygon(PackedVector2Array([Vector2(-8, 32), Vector2(-20, 40), Vector2(2, 38)]), orange)
	draw_colored_polygon(PackedVector2Array([Vector2(8, 32), Vector2(20, 40), Vector2(-2, 38)]), orange)

	# 头
	draw_circle(Vector2(-2, -22), 20.0, black)
	draw_circle(Vector2(-8, -20), 12.0, white)
	# 眼睛
	draw_circle(Vector2(-12, -24), 3.2, Color.WHITE)
	draw_circle(Vector2(-2, -24), 3.2, Color.WHITE)
	draw_circle(Vector2(-12, -24), 1.7, Color(0.1, 0.1, 0.15))
	draw_circle(Vector2(-2, -24), 1.7, Color(0.1, 0.1, 0.15))
	# 橙色喙
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, -14), Vector2(-34, -10), Vector2(-16, -6),
	]), orange)
	# 金色王冠
	var crown := PackedVector2Array([
		Vector2(-20, -38), Vector2(-22, -54), Vector2(-11, -44),
		Vector2(-2, -58), Vector2(7, -44), Vector2(18, -54), Vector2(16, -38),
	])
	draw_colored_polygon(crown, gold)
	draw_circle(Vector2(-2, -46), 3.0, Color(0.2, 0.55, 0.85))
	draw_hp_dots(-66.0)
