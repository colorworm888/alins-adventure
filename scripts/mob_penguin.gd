extends "res://scripts/creature_mob.gd"

## 南极普通敌人：滑行企鹅（肚子贴地滑行，左右摇摆），黑白配色。
func motion(delta: float) -> void:
	position.y = _base_y + sin(_time * 4.0 + _phase) * 3.0
func _draw() -> void:
	var t: float = _time
	var black := Color(0.14, 0.17, 0.24)
	var white := Color(0.96, 0.98, 1.0)
	var orange := Color(1.0, 0.6, 0.2)
	var tilt: float = sin(t * 6.0) * 0.12
	draw_set_transform(Vector2.ZERO, tilt, Vector2.ONE)
	# 身体
	draw_circle(Vector2(0, 4), 16.0, black)
	draw_circle(Vector2(-3, 6), 11.0, white)
	# 翅膀
	draw_colored_polygon(PackedVector2Array([Vector2(10, 0), Vector2(24, 8 + sin(t * 6.0) * 4.0), Vector2(10, 14)]), black)
	# 头
	draw_circle(Vector2(-4, -10), 12.0, black)
	draw_circle(Vector2(-8, -10), 7.0, white)
	draw_circle(Vector2(-10, -12), 2.2, Color.WHITE)
	draw_circle(Vector2(-10, -12), 1.2, Color(0.05, 0.05, 0.08))
	# 喙
	draw_colored_polygon(PackedVector2Array([Vector2(-16, -8), Vector2(-26, -6), Vector2(-16, -4)]), orange)
	# 脚
	draw_colored_polygon(PackedVector2Array([Vector2(-4, 18), Vector2(-12, 24), Vector2(4, 22)]), orange)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
