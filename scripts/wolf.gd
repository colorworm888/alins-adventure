extends Area2D

## 小狼 Boss：比普通敌人更灵活（移动更快 + 上下起伏跳跃），2 点血，需踩两次消灭
## 踩踏一次会掉血、变红闪烁；撞到玩家正常造伤

signal stomped(points: int)
signal hit_player

@export var speed: float = 165.0
@export var points: int = 40
@export var max_hp: int = 2

var hp: int = 2
var _time: float = 0.0
var _base_y: float = 0.0
var _bob_amp: float = 40.0
var _bob_freq: float = 3.0
var _dead: bool = false
var _hurt_flash: float = 0.0

func _ready() -> void:
	hp = max_hp
	_base_y = position.y
	_bob_amp = randf_range(28.0, 50.0)
	_bob_freq = randf_range(2.4, 3.6)
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	# 向左移动，比普通敌人更快
	position.x -= speed * delta
	# 灵活上下起伏，模拟跳跃
	position.y = _base_y - absf(sin(_time * _bob_freq)) * _bob_amp
	_hurt_flash = maxf(0.0, _hurt_flash - delta * 3.0)
	if position.x < -80.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	# 受伤闪烁：身体泛红
	var body := Color(0.42, 0.48, 0.62)
	if _hurt_flash > 0.0:
		body = body.lerp(Color(1.0, 0.3, 0.35), _hurt_flash)
	var dark := body.darkened(0.35)
	var face := Color(0.68, 0.74, 0.86)
	if _hurt_flash > 0.0:
		face = face.lerp(Color(1.0, 0.5, 0.5), _hurt_flash)

	# 尾巴（在身体后层）
	var tail := PackedVector2Array([
		Vector2(14, 10), Vector2(34, 2 + sin(_time * 6.0) * 6.0),
		Vector2(32, -10 + sin(_time * 6.0) * 6.0), Vector2(13, -2),
	])
	draw_colored_polygon(tail, dark)

	# 身体（胶囊）
	draw_rect(Rect2(-18, -14, 36, 32), body)
	draw_circle(Vector2(0, -14), 18.0, body)
	draw_circle(Vector2(0, 18), 18.0, body)

	# 头（略大，朝左）
	draw_circle(Vector2(-10, -6), 20.0, face)
	# 耳朵（尖三角）
	var ear_l := PackedVector2Array([Vector2(-26, -20), Vector2(-22, -40), Vector2(-10, -24)])
	var ear_r := PackedVector2Array([Vector2(2, -22), Vector2(8, -40), Vector2(14, -20)])
	draw_colored_polygon(ear_l, dark)
	draw_colored_polygon(ear_r, dark)
	# 口鼻（向左突出的白色吻部）
	draw_colored_polygon(PackedVector2Array([
		Vector2(-30, -2), Vector2(-18, 2), Vector2(-30, 10), Vector2(-38, 4),
	]), Color(0.9, 0.92, 0.96))
	draw_circle(Vector2(-37, 4), 3.0, Color(0.15, 0.15, 0.2))

	# 眼睛（凶狠：白底 + 深色瞳 + 眉）
	draw_circle(Vector2(-16, -9), 5.0, Color.WHITE)
	draw_circle(Vector2(-4, -9), 5.0, Color.WHITE)
	draw_circle(Vector2(-17, -9), 2.4, Color(0.9, 0.2, 0.2))
	draw_circle(Vector2(-5, -9), 2.4, Color(0.9, 0.2, 0.2))
	draw_line(Vector2(-22, -15), Vector2(-11, -12), dark, 2.0)
	draw_line(Vector2(-9, -12), Vector2(2, -15), dark, 2.0)

	# 血量标记：头顶显示剩余血点
	for i in range(max_hp):
		var dot_x := -8.0 + float(i) * 16.0
		var dot_color := Color(1.0, 0.4, 0.4) if i < hp else Color(0.3, 0.3, 0.35)
		draw_circle(Vector2(dot_x, -46), 4.0, dot_color)

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	var player_bottom := player.global_position.y + 30.0
	var from_above := player_bottom < global_position.y and player.velocity.y > 0.0
	if from_above:
		# 踩踏：先掉血
		hp -= 1
		player.call("bounce")
		if hp <= 0:
			_dead = true
			set_deferred("monitoring", false)
			stomped.emit(points)
			queue_free()
		else:
			# 未消灭：仅闪烁提示，不再加速（儿童友好）
			_hurt_flash = 1.0
	else:
		_dead = true
		set_deferred("monitoring", false)
		hit_player.emit()
		queue_free()
