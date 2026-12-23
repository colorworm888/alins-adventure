extends "res://scripts/creature_mob.gd"

## 雪山普通敌人：滚雪球（边滚边加速感），白色雪球带旋转纹理。
func motion(delta: float) -> void:
	# 贴地滚动，紧凑起伏
	position.y = _base_y - absf(sin(_time * 6.0 + _phase)) * 4.0
func _draw() -> void:
	var a: float = _time * 7.0
	var snow := Color(0.94, 0.97, 1.0)
	var shade := Color(0.72, 0.84, 0.92)
	draw_circle(Vector2.ZERO, 17.0, snow)
	draw_arc(Vector2.ZERO, 17.0, 0.0, TAU, 16, shade, 2.0)
	# 旋转的灰纹与雪花点
	for k in range(4):
		var ang: float = a + float(k) * TAU / 4.0
		draw_circle(Vector2(cos(ang) * 9.0, sin(ang) * 9.0), 3.0, shade)
	draw_circle(Vector2(cos(a * 1.3) * 5.0, sin(a * 1.3) * 5.0), 2.4, Color(0.55, 0.75, 0.9))
	# 眼睛
	draw_circle(Vector2(-6, -3), 2.6, Color(0.15, 0.2, 0.3))
	draw_circle(Vector2(3, -3), 2.6, Color(0.15, 0.2, 0.3))
