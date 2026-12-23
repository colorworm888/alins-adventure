extends "res://scripts/creature_mob.gd"

## 湖泊普通敌人：跳跳鱼（跃出水面弧线），银蓝配色。
func motion(delta: float) -> void:
	position.y = _base_y - absf(sin(_time * 4.5 + _phase)) * 48.0
func _draw() -> void:
	var t: float = _time
	var body := Color(0.45, 0.78, 0.88)
	var light := Color(0.75, 0.92, 0.96)
	var dark := Color(0.25, 0.55, 0.70)
	# 尾鳍
	draw_colored_polygon(PackedVector2Array([
		Vector2(14, 0), Vector2(30, -12 + sin(t * 8.0) * 4.0), Vector2(28, 0), Vector2(30, 12 + sin(t * 8.0) * 4.0),
	]), dark)
	# 身体
	draw_circle(Vector2(0, 0), 15.0, body)
	draw_circle(Vector2(-2, -4), 10.0, light)
	# 背鳍
	draw_colored_polygon(PackedVector2Array([Vector2(-4, -13), Vector2(4, -26), Vector2(10, -11)]), dark)
	# 眼
	draw_circle(Vector2(-8, -3), 3.2, Color.WHITE)
	draw_circle(Vector2(-8, -3), 1.6, Color(0.05, 0.08, 0.1))
	# 嘴
	draw_line(Vector2(-14, 3), Vector2(-9, 5), dark, 1.6)
