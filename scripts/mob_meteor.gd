extends "res://scripts/creature_mob.gd"

## 太空普通敌人：漂浮陨石（旋转 + 上下漂移），灰褐带发光裂纹。
func motion(delta: float) -> void:
	position.y = _base_y - 30.0 + sin(_time * 1.5 + _phase) * 30.0
func _draw() -> void:
	var t: float = _time
	var a: float = t * 2.0
	var rock := Color(0.38, 0.36, 0.42)
	var light := Color(0.55, 0.52, 0.60)
	var glow := Color(0.45, 0.85, 1.0)
	draw_set_transform(Vector2.ZERO, a, Vector2.ONE)
	# 不规则岩体
	draw_colored_polygon(PackedVector2Array([
		Vector2(-16, -4), Vector2(-8, -16), Vector2(8, -14), Vector2(17, -2),
		Vector2(12, 14), Vector2(-6, 17), Vector2(-16, 8),
	]), rock)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-8, -16), Vector2(8, -14), Vector2(4, -4), Vector2(-6, -6),
	]), light)
	# 陨石坑
	draw_circle(Vector2(-4, 4), 4.0, rock.darkened(0.3))
	draw_circle(Vector2(8, 6), 3.0, rock.darkened(0.3))
	# 发光裂纹
	draw_line(Vector2(-10, -6), Vector2(-2, 2), glow, 2.0)
	draw_line(Vector2(-2, 2), Vector2(6, -2), glow, 1.6)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# 拖尾光点
	draw_circle(Vector2(22 + sin(t * 6.0) * 4.0, 0), 2.5, Color(0.6, 0.9, 1.0, 0.6))
