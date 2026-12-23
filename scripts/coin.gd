extends Area2D

## 金币：从右侧进入、向左飘动，带上下浮动与 3D 翻转闪光效果，碰到玩家即被收集

signal collected(at: Vector2)

@export var speed: float = 150.0

var _time: float = 0.0
var _base_y: float = 0.0
var _float_amp: float = 10.0
var _float_freq: float = 2.5
var _dead: bool = false
var _font: Font = null
var _magnet_target: Node2D = null   # 磁铁道具激活时，金币会被吸向玩家

func _ready() -> void:
	_base_y = position.y
	_float_amp = randf_range(6.0, 14.0)
	_float_freq = randf_range(2.0, 3.2)
	_font = ThemeDB.fallback_font
	body_entered.connect(_on_body_entered)

func set_magnet_target(target: Node2D) -> void:
	_magnet_target = target

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	if _magnet_target != null and is_instance_valid(_magnet_target):
		# 磁铁吸引：朝玩家直线飞去，速度渐快
		var dir: Vector2 = (_magnet_target.global_position - global_position).normalized()
		position += dir * 360.0 * delta
	else:
		position.x -= speed * delta
		position.y = _base_y + sin(_time * _float_freq) * _float_amp
	if position.x < -60.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	if _font == null:
		return
	# 3D 翻转：用 cos 缩放横向宽度模拟金币旋转
	var flip := absf(cos(_time * 4.0))
	var w := maxf(0.12, flip)
	var gold := Color(1.0, 0.84, 0.22)
	var gold_dark := Color(0.85, 0.6, 0.08)

	# 外发光
	draw_circle(Vector2.ZERO, 24.0, Color(1.0, 0.9, 0.4, 0.12))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(w, 1.0))
	# 金币本体
	draw_circle(Vector2.ZERO, 17.0, gold_dark)
	draw_circle(Vector2.ZERO, 14.0, gold)
	draw_arc(Vector2.ZERO, 14.0, 0.0, TAU, 24, Color(1.0, 0.96, 0.6), 1.5)
	# 中央星形
	var star: PackedVector2Array = PackedVector2Array()
	for i in range(10):
		var a := -PI / 2.0 + TAU * float(i) / 10.0
		var r := 9.0 if i % 2 == 0 else 4.0
		star.append(Vector2(cos(a), sin(a)) * r)
	draw_colored_polygon(star, Color(1.0, 0.95, 0.55))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	# 高光小星点
	var sparkle := 0.5 + 0.5 * sin(_time * 6.0)
	draw_circle(Vector2(11.0, -11.0), 2.0 + sparkle * 1.5, Color(1.0, 1.0, 0.9, 0.7 + sparkle * 0.3))

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	_dead = true
	set_deferred("monitoring", false)
	collected.emit(global_position)
	queue_free()
