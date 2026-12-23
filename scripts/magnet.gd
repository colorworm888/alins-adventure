extends Area2D

## 磁铁道具：从右侧飘入，红色马蹄磁铁，碰到玩家激活 6 秒吸金币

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
	position.y = _base_y + sin(_time * 2.4) * 12.0
	if position.x < -60.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	var pulse: float = 0.5 + 0.5 * sin(_time * 4.0)
	# 外发光
	draw_circle(Vector2.ZERO, 26.0, Color(1.0, 0.35, 0.45, 0.10 + pulse * 0.06))
	# U 形磁铁（用两条粗线 + 端点）
	draw_arc(Vector2(0, 2), 13.0, 0.0, PI, 16, Color(0.9, 0.2, 0.25), 8.0)
	draw_rect(Rect2(-17, 2, 8, 14), Color(0.9, 0.2, 0.25))
	draw_rect(Rect2(9, 2, 8, 14), Color(0.9, 0.2, 0.25))
	# 磁极（蓝/红）
	draw_rect(Rect2(-17, 14, 8, 5), Color(0.35, 0.65, 1.0))
	draw_rect(Rect2(9, 14, 8, 5), Color(1.0, 0.35, 0.35))
	draw_circle(Vector2(0, -2), 4.0, Color(1.0, 0.85, 0.85, 0.6 + pulse * 0.3))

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
