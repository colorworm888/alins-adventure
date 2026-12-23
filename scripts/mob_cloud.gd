extends "res://scripts/creature_mob.gd"

## 第十三关（云端天空城）普通敌人：云朵精灵（蓬松白云 + 小闪电眼，缓慢漂浮）

func motion(delta: float) -> void:
	position.y = _base_y + sin(_time * 1.8 + _phase) * 22.0

func _draw() -> void:
	var t: float = _time
	var white := Color(1.0, 1.0, 1.0, 0.95)
	var shade := Color(0.78, 0.86, 1.0, 0.9)
	var eye := Color(0.25, 0.35, 0.55)
	# 蓬松云身
	draw_circle(Vector2(-12, 4), 12.0, shade)
	draw_circle(Vector2(12, 4), 12.0, shade)
	draw_circle(Vector2(0, -6), 15.0, white)
	draw_circle(Vector2(0, 6), 14.0, white)
	draw_circle(Vector2(-16, 8), 9.0, white)
	draw_circle(Vector2(16, 8), 9.0, white)
	# 眼睛（带困意眨动）
	var blink: bool = fmod(t + _phase, 3.2) > 3.0
	if blink:
		draw_line(Vector2(-9, -4), Vector2(-3, -4), eye, 2.0)
		draw_line(Vector2(3, -4), Vector2(9, -4), eye, 2.0)
	else:
		draw_circle(Vector2(-6, -4), 2.6, eye)
		draw_circle(Vector2(6, -4), 2.6, eye)
	# 腮红
	draw_circle(Vector2(-12, 1), 3.0, Color(1.0, 0.6, 0.7, 0.6))
	draw_circle(Vector2(12, 1), 3.0, Color(1.0, 0.6, 0.7, 0.6))
