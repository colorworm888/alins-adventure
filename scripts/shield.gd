extends Area2D

## 护盾奖励道具：从右侧飘入，青色发光盾牌，碰到玩家即获得一层护盾

signal collected

@export var speed: float = 140.0

var _time: float = 0.0
var _base_y: float = 0.0
var _dead: bool = false

func _ready() -> void:
	_base_y = position.y
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	position.x -= speed * delta
	position.y = _base_y + sin(_time * 2.2) * 14.0
	if position.x < -60.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	var pulse := 0.5 + 0.5 * sin(_time * 4.0)
	# 外发光
	draw_circle(Vector2.ZERO, 26.0, Color(0.35, 0.9, 1.0, 0.1 + pulse * 0.06))
	# 盾牌形状
	var shield := PackedVector2Array([
		Vector2(0, -18), Vector2(15, -11), Vector2(15, 5),
		Vector2(0, 19), Vector2(-15, 5), Vector2(-15, -11),
	])
	draw_colored_polygon(shield, Color(0.2, 0.65, 0.85, 0.9))
	draw_polyline(shield, Color(0.6, 0.95, 1.0, 0.95), 2.0, true)
	# 盾牌中央高光符号
	draw_circle(Vector2(0, -1), 6.0, Color(0.75, 1.0, 1.0, 0.6 + pulse * 0.35))
	draw_arc(Vector2(0, -1), 6.0, 0.0, TAU, 16, Color(1.0, 1.0, 1.0, 0.9), 1.5)

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	_dead = true
	set_deferred("monitoring", false)
	collected.emit()
	queue_free()
