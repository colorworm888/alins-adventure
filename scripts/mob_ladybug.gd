extends "res://scripts/creature_mob.gd"

## 第十一关（昆虫王国）普通敌人：七星瓢虫（贴地爬行，偶尔振翅小跳），红色带黑点。
const HOP: float = 22.0
func motion(delta: float) -> void:
	# 贴地小幅蹦跳，模拟瓢虫爬行
	position.y = _base_y - absf(sin(_time * 6.0 + _phase)) * HOP
func _draw() -> void:
	var t: float = _time
	var red := Color(0.92, 0.16, 0.18)
	var dark := Color(0.10, 0.08, 0.10)
	# 触角
	draw_line(Vector2(-5, -14), Vector2(-11, -22), dark, 1.6)
	draw_line(Vector2(5, -14), Vector2(11, -22), dark, 1.6)
	draw_circle(Vector2(-11, -22), 2.0, dark)
	draw_circle(Vector2(11, -22), 2.0, dark)
	# 六条腿
	for k in range(3):
		var ly: float = -4.0 + float(k) * 9.0
		draw_line(Vector2(-12, ly), Vector2(-20, ly + 5.0), dark, 1.8)
		draw_line(Vector2(12, ly), Vector2(20, ly + 5.0), dark, 1.8)
	# 鞘翅（红色圆壳）
	draw_circle(Vector2(0, 0), 17.0, red)
	draw_circle(Vector2(-3, -4), 10.0, Color(1.0, 0.32, 0.28))
	# 中缝
	draw_line(Vector2(0, -15), Vector2(0, 15), dark, 1.6)
	# 头部
	draw_circle(Vector2(0, -14), 8.0, dark)
	# 七个黑点
	for p in [Vector2(-8, -5), Vector2(8, -5), Vector2(-9, 4), Vector2(9, 4),
			Vector2(0, -3), Vector2(-5, 9), Vector2(5, 9)]:
		draw_circle(p, 3.0, dark)
	# 眼睛高光
	draw_circle(Vector2(-3, -16), 1.8, Color.WHITE)
	draw_circle(Vector2(3, -16), 1.8, Color.WHITE)
