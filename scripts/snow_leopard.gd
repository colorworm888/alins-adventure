extends Area2D

## 第三关（冰封雪原）最终大 Boss：雪豹王
## 雪白毛皮 + 深色斑点 + 冰蓝眼睛 + 冰晶王冠，3 点血、踩后不加速（儿童友好）。
## 复用狼王/老虎的逻辑骨架，仅绘制不同。击败后进入火山关。

signal stomped(points: int)
signal hit_player
signal defeated

@export var speed: float = 130.0
@export var points: int = 100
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
	_bob_freq = randf_range(1.7, 2.4)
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

	var fur := Color(0.93, 0.96, 1.0)
	var shade := Color(0.72, 0.82, 0.92)
	var spot := Color(0.28, 0.36, 0.48)
	var ice := Color(0.55, 0.88, 1.0)
	if _hurt_flash > 0.0:
		fur = fur.lerp(Color(1.0, 0.4, 0.45), _hurt_flash)
		shade = shade.lerp(Color(1.0, 0.5, 0.55), _hurt_flash)

	# 蓬松长尾（带斑点）
	var tail := PackedVector2Array([
		Vector2(14, 10), Vector2(46, 8 + sin(_time * 5.0) * 12.0),
		Vector2(44, -14 + sin(_time * 5.0) * 12.0), Vector2(13, -2),
	])
	draw_colored_polygon(tail, shade)
	for k in range(3):
		draw_circle(Vector2(26.0 + float(k) * 6.0, -2.0 + sin(_time * 5.0) * 8.0), 2.6, spot)

	# 身体（圆润胶囊）
	draw_rect(Rect2(-18, -14, 36, 32), fur)
	draw_circle(Vector2(0, -14), 18.0, fur)
	draw_circle(Vector2(0, 18), 18.0, fur)
	# 身上玫瑰斑点
	var spots := [Vector2(-10, -8), Vector2(2, -4), Vector2(12, -10), Vector2(-4, 8), Vector2(9, 12), Vector2(-13, 4)]
	for p in spots:
		draw_circle(p, 3.4, spot)
		draw_circle(p + Vector2(1.0, -1.0), 1.4, fur)

	# 头（朝左，圆脸）
	draw_circle(Vector2(-11, -6), 21.0, fur)
	# 耳朵
	draw_colored_polygon(PackedVector2Array([Vector2(-28, -20), Vector2(-24, -42), Vector2(-11, -24)]), shade)
	draw_colored_polygon(PackedVector2Array([Vector2(2, -22), Vector2(8, -42), Vector2(15, -20)]), shade)
	# 白色吻部
	draw_colored_polygon(PackedVector2Array([
		Vector2(-34, 0), Vector2(-20, 3), Vector2(-34, 12), Vector2(-42, 5),
	]), Color.WHITE)
	draw_circle(Vector2(-41, 5), 3.6, spot)
	# 冰蓝眼睛
	draw_circle(Vector2(-18, -9), 5.8, Color.WHITE)
	draw_circle(Vector2(-5, -9), 5.8, Color.WHITE)
	draw_circle(Vector2(-19, -9), 3.0, ice)
	draw_circle(Vector2(-6, -9), 3.0, ice)
	draw_circle(Vector2(-19, -9), 1.5, Color(0.1, 0.2, 0.35))
	draw_circle(Vector2(-6, -9), 1.5, Color(0.1, 0.2, 0.35))
	# 脸颊纹
	draw_line(Vector2(-26, -2), Vector2(-20, -4), spot, 2.2)
	draw_line(Vector2(-30, 4), Vector2(-22, 3), spot, 2.2)

	# 冰晶王冠
	var crown := PackedVector2Array([
		Vector2(-20, -30), Vector2(-22, -46), Vector2(-11, -36),
		Vector2(-2, -52), Vector2(7, -36), Vector2(18, -46), Vector2(16, -30),
	])
	draw_colored_polygon(crown, ice)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-2, -52), Vector2(-6, -40), Vector2(2, -40),
	]), Color(0.85, 0.97, 1.0))
	for cx in [-19.0, -2.0, 15.0]:
		draw_circle(Vector2(cx, -31.0), 2.4, Color(0.35, 0.75, 1.0))

	# 血点
	for i in range(max_hp):
		var dot_x := (float(i) - float(max_hp - 1) / 2.0) * 12.0
		var dot_color := Color(1.0, 0.4, 0.4) if i < hp else Color(0.3, 0.35, 0.42)
		draw_circle(Vector2(dot_x, -58.0), 3.0, dot_color)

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
