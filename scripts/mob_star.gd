extends "res://scripts/creature_mob.gd"

## 第十四关（梦境星河）普通敌人：星星精灵（五角星 + 眨眼，缓慢漂浮旋转）

func motion(delta: float) -> void:
	position.y = _base_y + sin(_time * 2.4 + _phase) * 18.0

func _draw() -> void:
	var t: float = _time
	var rot: float = sin(t * 1.6 + _phase) * 0.3
	draw_set_transform(Vector2.ZERO, rot, Vector2.ONE)
	var star := PackedVector2Array()
	for i in range(10):
		var a: float = -PI / 2.0 + TAU * float(i) / 10.0
		var r: float = 17.0 if i % 2 == 0 else 7.5
		star.append(Vector2(cos(a), sin(a)) * r)
	# 光晕
	draw_circle(Vector2.ZERO, 21.0, Color(1.0, 0.94, 0.6, 0.15))
	draw_colored_polygon(star, Color(1.0, 0.86, 0.35))
	draw_polyline(star, Color(1.0, 0.96, 0.7), 1.5, true)
	# 眼睛
	var eye := Color(0.4, 0.3, 0.15)
	draw_circle(Vector2(-4, -1), 1.8, eye)
	draw_circle(Vector2(4, -1), 1.8, eye)
	draw_arc(Vector2(0, 3), 3.0, 0.0, PI, 8, eye, 1.2)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
