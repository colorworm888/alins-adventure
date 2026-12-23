extends "res://scripts/creature_mob.gd"

## 第十二关（糖果王国）普通敌人：软糖熊（Q弹小跳，半透明彩色软糖）

func motion(delta: float) -> void:
	position.y = _base_y - absf(sin(_time * 5.5 + _phase)) * 26.0

func _draw() -> void:
	var t: float = _time
	var wobble: float = 1.0 + sin(t * 8.0 + _phase) * 0.08
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(wobble, 1.0 / wobble))
	var body: Color = Color(1.0, 0.45, 0.62, 0.9)
	var dark := Color(0.55, 0.18, 0.32)
	# 外发光
	draw_circle(Vector2(0, 0), 21.0, Color(1.0, 0.6, 0.75, 0.18))
	# 耳朵
	draw_circle(Vector2(-11, -13), 6.5, body)
	draw_circle(Vector2(11, -13), 6.5, body)
	draw_circle(Vector2(-11, -13), 3.0, Color(1.0, 0.75, 0.82, 0.9))
	draw_circle(Vector2(11, -13), 3.0, Color(1.0, 0.75, 0.82, 0.9))
	# 身体
	draw_circle(Vector2(0, 2), 15.0, body)
	draw_circle(Vector2(-4, -3), 8.0, Color(1.0, 0.7, 0.8, 0.7))
	# 手脚
	draw_circle(Vector2(-13, 9), 5.0, body)
	draw_circle(Vector2(13, 9), 5.0, body)
	# 眼睛
	draw_circle(Vector2(-5, -1), 2.6, dark)
	draw_circle(Vector2(5, -1), 2.6, dark)
	draw_circle(Vector2(-6, -2), 1.0, Color.WHITE)
	draw_circle(Vector2(4, -2), 1.0, Color.WHITE)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
