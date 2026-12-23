extends Area2D

## 第四关（火山）最终大 Boss：熔岩霸主
## 黑曜石身躯 + 发光熔岩裂纹 + 熔岩角，3 点血、踩后不加速（儿童友好）。
## 复用狼王/老虎的逻辑骨架，仅绘制不同。击败后全部通关。

signal stomped(points: int)
signal hit_player
signal defeated

@export var speed: float = 134.0
@export var points: int = 120
@export var max_hp: int = 3

var hp: int = 3
var _time: float = 0.0
var _base_y: float = 0.0
var _bob_amp: float = 46.0
var _bob_freq: float = 2.0
var _dead: bool = false
var _hurt_flash: float = 0.0

func _ready() -> void:
	add_to_group("boss")
	hp = max_hp
	_base_y = position.y
	_bob_amp = randf_range(36.0, 52.0)
	_bob_freq = randf_range(1.9, 2.6)
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	position.x -= speed * delta
	position.y = _base_y - absf(sin(_time * _bob_freq)) * _bob_amp
	_hurt_flash = maxf(0.0, _hurt_flash - delta * 3.0)
	if position.x < -120.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.6, 1.6))

	var rock := Color(0.18, 0.13, 0.14)
	var rock_light := Color(0.30, 0.20, 0.20)
	var lava := Color(1.0, 0.42, 0.10)
	var lava_hot := Color(1.0, 0.85, 0.35)
	var glow := 0.85 + sin(_time * 6.0) * 0.15
	if _hurt_flash > 0.0:
		rock = rock.lerp(Color(1.0, 0.3, 0.35), _hurt_flash)

	# 尾巴（熔岩尖锥）
	var tail := PackedVector2Array([
		Vector2(14, 10), Vector2(48, 6 + sin(_time * 5.0) * 10.0),
		Vector2(46, -12 + sin(_time * 5.0) * 10.0), Vector2(13, -2),
	])
	draw_colored_polygon(tail, rock)
	for k in range(3):
		draw_line(Vector2(30.0 + float(k) * 5.0, 2.0), Vector2(32.0 + float(k) * 5.0, -6.0), lava * glow, 2.6)

	# 身体（厚重黑曜石）
	draw_rect(Rect2(-18, -14, 36, 32), rock)
	draw_circle(Vector2(0, -14), 18.0, rock)
	draw_circle(Vector2(0, 18), 18.0, rock)
	# 发光熔岩裂纹
	draw_line(Vector2(-14, -12), Vector2(-6, -2), lava * glow, 3.0)
	draw_line(Vector2(-6, -2), Vector2(-12, 10), lava * glow, 2.6)
	draw_line(Vector2(4, -14), Vector2(10, -4), lava * glow, 3.0)
	draw_line(Vector2(10, -4), Vector2(2, 12), lava * glow, 2.6)
	draw_line(Vector2(-14, -12), Vector2(4, -14), lava_hot * glow, 1.4)

	# 头（朝左）
	draw_circle(Vector2(-11, -6), 21.0, rock_light)
	# 熔岩犄角
	draw_colored_polygon(PackedVector2Array([Vector2(-26, -18), Vector2(-34, -44), Vector2(-18, -26)]), rock)
	draw_colored_polygon(PackedVector2Array([Vector2(4, -20), Vector2(14, -44), Vector2(16, -18)]), rock)
	draw_line(Vector2(-30, -32), Vector2(-27, -22), lava_hot * glow, 2.0)
	draw_line(Vector2(10, -34), Vector2(9, -24), lava_hot * glow, 2.0)
	# 吻部
	draw_colored_polygon(PackedVector2Array([
		Vector2(-34, 0), Vector2(-20, 3), Vector2(-34, 12), Vector2(-42, 5),
	]), rock_light)
	draw_circle(Vector2(-41, 5), 3.6, lava_hot * glow)
	# 发光眼睛
	draw_circle(Vector2(-18, -9), 6.0, Color(0.05, 0.03, 0.03))
	draw_circle(Vector2(-5, -9), 6.0, Color(0.05, 0.03, 0.03))
	draw_circle(Vector2(-18, -9), 3.6, lava * glow)
	draw_circle(Vector2(-5, -9), 3.6, lava * glow)
	draw_circle(Vector2(-18, -9), 1.7, lava_hot)
	draw_circle(Vector2(-5, -9), 1.7, lava_hot)
	# 火焰鬃毛（头顶跳动的火苗）
	for i in range(5):
		var fx := -22.0 + float(i) * 10.0
		var fh := 10.0 + 6.0 * absf(sin(_time * 7.0 + float(i)))
		draw_colored_polygon(PackedVector2Array([
			Vector2(fx - 5.0, -26.0), Vector2(fx, -26.0 - fh), Vector2(fx + 5.0, -26.0),
		]), Color(1.0, 0.35 + 0.1 * float(i % 2), 0.1, 0.85))

	# 血点
	for i in range(max_hp):
		var dot_x := (float(i) - float(max_hp - 1) / 2.0) * 12.0
		var dot_color := Color(1.0, 0.4, 0.4) if i < hp else Color(0.35, 0.3, 0.3)
		draw_circle(Vector2(dot_x, -56.0), 3.0, dot_color)

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	var player_bottom := player.global_position.y + 30.0
	var from_above := player_bottom < global_position.y and player.velocity.y > 0.0
	if from_above:
		hp -= 1
		player.call("bounce")
		if hp <= 0:
			_dead = true
			set_deferred("monitoring", false)
			stomped.emit(points)
			defeated.emit()
			queue_free()
		else:
			_hurt_flash = 1.0
	else:
		_dead = true
		set_deferred("monitoring", false)
		hit_player.emit()
		queue_free()
