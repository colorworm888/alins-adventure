extends Area2D

## 草原关最终大 Boss：狼王（Alpha）
## 体型更大、3 点血、戴金色王冠，移动灵活。踩 3 次消灭，击败后本关通关。
## 踩踏一次会掉血、变红闪烁；撞到玩家正常造伤。

signal stomped(points: int)
signal hit_player
signal defeated

@export var speed: float = 128.0
@export var points: int = 60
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
	# 整体放大 1.6 倍绘制
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.6, 1.6))

	var body := Color(0.30, 0.33, 0.42)
	if _hurt_flash > 0.0:
		body = body.lerp(Color(1.0, 0.3, 0.35), _hurt_flash)
	var dark := body.darkened(0.35)
	var face := Color(0.55, 0.58, 0.70)
	if _hurt_flash > 0.0:
		face = face.lerp(Color(1.0, 0.5, 0.5), _hurt_flash)

	# 蓬松鬃毛（一圈深色毛）
	for i in range(10):
		var a := float(i) / 10.0 * TAU
		draw_circle(Vector2(cos(a), sin(a)) * 20.0, 11.0, dark)

	# 尾巴
	var tail := PackedVector2Array([
		Vector2(14, 10), Vector2(38, 2 + sin(_time * 6.0) * 8.0),
		Vector2(36, -12 + sin(_time * 6.0) * 8.0), Vector2(13, -2),
	])
	draw_colored_polygon(tail, dark)

	# 身体
	draw_rect(Rect2(-18, -14, 36, 32), body)
	draw_circle(Vector2(0, -14), 18.0, body)
	draw_circle(Vector2(0, 18), 18.0, body)

	# 头（朝左）
	draw_circle(Vector2(-11, -6), 21.0, face)
	# 耳朵
	draw_colored_polygon(PackedVector2Array([Vector2(-28, -20), Vector2(-24, -42), Vector2(-11, -24)]), dark)
	draw_colored_polygon(PackedVector2Array([Vector2(2, -22), Vector2(8, -42), Vector2(15, -20)]), dark)
	# 吻部
	draw_colored_polygon(PackedVector2Array([
		Vector2(-32, -2), Vector2(-18, 2), Vector2(-32, 11), Vector2(-40, 4),
	]), Color(0.92, 0.93, 0.97))
	draw_circle(Vector2(-39, 4), 3.4, Color(0.15, 0.15, 0.2))

	# 凶狠眼睛
	draw_circle(Vector2(-17, -9), 5.5, Color.WHITE)
	draw_circle(Vector2(-4, -9), 5.5, Color.WHITE)
	draw_circle(Vector2(-18, -9), 2.8, Color(0.9, 0.15, 0.15))
	draw_circle(Vector2(-5, -9), 2.8, Color(0.9, 0.15, 0.15))
	draw_line(Vector2(-23, -16), Vector2(-11, -12), dark, 2.2)
	draw_line(Vector2(-9, -12), Vector2(3, -16), dark, 2.2)

	# 金色王冠
	var crown := PackedVector2Array([
		Vector2(-20, -30), Vector2(-20, -44), Vector2(-11, -36),
		Vector2(-2, -50), Vector2(7, -36), Vector2(16, -44), Vector2(16, -30),
	])
	draw_colored_polygon(crown, Color(1.0, 0.82, 0.25))
	for cx in [-19.0, -2.0, 15.0]:
		draw_circle(Vector2(cx, -31.0), 2.2, Color(0.95, 0.25, 0.55))

	# 血点（头顶王冠上方）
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
			# 未消灭：仅闪烁提示，不再加速（儿童友好）
			_hurt_flash = 1.0
	else:
		_dead = true
		set_deferred("monitoring", false)
		hit_player.emit()
		queue_free()
