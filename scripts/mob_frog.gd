extends "res://scripts/creature_mob.gd"

## 雨林普通敌人：箭毒蛙（弹跳前进），翠绿+橙斑。
const HOP: float = 42.0
func motion(delta: float) -> void:
	position.y = _base_y - absf(sin(_time * 5.0 + _phase)) * HOP
func _draw() -> void:
	var t: float = _time
	var green := Color(0.25, 0.78, 0.32)
	var dark := Color(0.10, 0.45, 0.18)
	var orange := Color(1.0, 0.55, 0.15)
	# 后腿
	draw_circle(Vector2(12, 12 + sin(t * 10.0) * 3.0), 8.0, dark)
	draw_circle(Vector2(-12, 12 - sin(t * 10.0) * 3.0), 8.0, dark)
	# 身体
	draw_circle(Vector2(0, 2), 16.0, green)
	draw_circle(Vector2(-2, 8), 11.0, Color(0.55, 0.88, 0.45))
	# 橙斑
	for p in [Vector2(-6, -4), Vector2(6, 2), Vector2(0, 10)]:
		draw_circle(p, 3.2, orange)
	# 眼睛（凸起）
	draw_circle(Vector2(-8, -12), 5.5, green)
	draw_circle(Vector2(8, -12), 5.5, green)
	draw_circle(Vector2(-8, -12), 2.8, Color.WHITE)
	draw_circle(Vector2(8, -12), 2.8, Color.WHITE)
	draw_circle(Vector2(-8, -12), 1.5, Color(0.05, 0.05, 0.05))
	draw_circle(Vector2(8, -12), 1.5, Color(0.05, 0.05, 0.05))
