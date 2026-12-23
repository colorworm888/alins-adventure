extends Area2D

## 第二关（温寒带森林）最终大 Boss：老虎
## 橙黑条纹、戴王冠、3 点血、灵活跳跃。踩 3 次消灭，击败后全部通关。
## 复用狼王的逻辑骨架，仅绘制不同。

signal stomped(points: int)
signal hit_player
signal defeated

@export var speed: float = 125.0
@export var points: int = 80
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
	_bob_amp = randf_range(38.0, 54.0)
	_bob_freq = randf_range(1.8, 2.6)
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

	var orange := Color(0.95, 0.55, 0.15)
	var dark := Color(0.15, 0.12, 0.10)
	var cream := Color(1.0, 0.92, 0.72)
	if _hurt_flash > 0.0:
		orange = orange.lerp(Color(1.0, 0.3, 0.35), _hurt_flash)
		cream = cream.lerp(Color(1.0, 0.5, 0.5), _hurt_flash)

	# 尾巴（带条纹）
	var tail := PackedVector2Array([
		Vector2(14, 10), Vector2(44, 6 + sin(_time * 5.0) * 10.0),
		Vector2(42, -12 + sin(_time * 5.0) * 10.0), Vector2(13, -2),
	])
	draw_colored_polygon(tail, orange)
	for k in range(3):
		var ty := 6.0 + float(k) * -5.0
		draw_line(Vector2(24.0 + float(k) * 6.0, ty), Vector2(26.0 + float(k) * 6.0, ty - 12.0), dark, 3.0)

	# 身体（圆润胶囊）
	draw_rect(Rect2(-18, -14, 36, 32), orange)
	draw_circle(Vector2(0, -14), 18.0, orange)
	draw_circle(Vector2(0, 18), 18.0, orange)
	# 身体条纹
	for k in range(4):
		var sx := -12.0 + float(k) * 9.0
		draw_line(Vector2(sx, -16.0), Vector2(sx - 3.0, 16.0), dark, 3.5)

	# 头（朝左，大圆脸）
	draw_circle(Vector2(-11, -6), 21.0, orange)
	# 耳朵（圆三角）
	draw_colored_polygon(PackedVector2Array([Vector2(-28, -22), Vector2(-24, -42), Vector2(-12, -24)]), dark)
	draw_colored_polygon(PackedVector2Array([Vector2(4, -24), Vector2(10, -42), Vector2(16, -20)]), dark)
	draw_circle(Vector2(-24, -30), 4.0, cream)
	draw_circle(Vector2(8, -30), 4.0, cream)
	# 白色吻部
	draw_colored_polygon(PackedVector2Array([
		Vector2(-34, 0), Vector2(-20, 3), Vector2(-34, 12), Vector2(-42, 5),
	]), cream)
	draw_circle(Vector2(-41, 5), 3.6, dark)
	# 额头王字纹（老虎标志）
	draw_line(Vector2(-14, -24), Vector2(-8, -24), dark, 3.0)
	draw_line(Vector2(-11, -26), Vector2(-11, -18), dark, 3.0)
	draw_line(Vector2(-18, -19), Vector2(-4, -19), dark, 2.5)
	# 眼睛
	draw_circle(Vector2(-18, -9), 5.5, cream)
	draw_circle(Vector2(-5, -9), 5.5, cream)
	draw_circle(Vector2(-19, -9), 2.8, Color(0.9, 0.75, 0.1))
	draw_circle(Vector2(-6, -9), 2.8, Color(0.9, 0.75, 0.1))
	draw_circle(Vector2(-19, -9), 1.4, dark)
	draw_circle(Vector2(-6, -9), 1.4, dark)
	# 脸颊条纹
	draw_line(Vector2(-26, -2), Vector2(-20, -4), dark, 2.5)
	draw_line(Vector2(-30, 4), Vector2(-22, 3), dark, 2.5)

	# 金色王冠
	var crown := PackedVector2Array([
		Vector2(-20, -30), Vector2(-20, -44), Vector2(-11, -36),
		Vector2(-2, -50), Vector2(7, -36), Vector2(16, -44), Vector2(16, -30),
	])
	draw_colored_polygon(crown, Color(1.0, 0.82, 0.25))
	for cx in [-19.0, -2.0, 15.0]:
		draw_circle(Vector2(cx, -31.0), 2.2, Color(0.95, 0.25, 0.55))

	# 血点
	for i in range(max_hp):
		var dot_x := (float(i) - float(max_hp - 1) / 2.0) * 12.0
		var dot_color := Color(1.0, 0.4, 0.4) if i < hp else Color(0.3, 0.3, 0.35)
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
