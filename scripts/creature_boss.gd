extends Area2D

## 通用 Boss 逻辑基类：移动、上下起伏、3 点血、踩踏判定、受伤闪烁、defeated 信号。
## 具体 Boss 脚本继承本类，只需重写 _draw() 绘制自己的形象。
## 儿童友好：踩后不加速、3 血、起伏幅度温和。

signal stomped(points: int)
signal hit_player
signal defeated

@export var speed: float = 130.0
@export var points: int = 90
@export var max_hp: int = 3
@export var bob_amp: float = 40.0
@export var bob_freq: float = 2.0
@export var scale_size: float = 1.6

var hp: int = 3
var _time: float = 0.0
var _base_y: float = 0.0
var _dead: bool = false
var _hurt_flash: float = 0.0

func _ready() -> void:
	add_to_group("boss")
	hp = max_hp
	_base_y = position.y
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	position.x -= speed * delta
	position.y = _base_y - absf(sin(_time * bob_freq)) * bob_amp
	_hurt_flash = maxf(0.0, _hurt_flash - delta * 3.0)
	if position.x < -120.0:
		queue_free()
	queue_redraw()

func _draw() -> void:
	# 子类重写绘制；默认画一个占位圆，避免漏写时隐身
	draw_circle(Vector2.ZERO, 20.0, Color(0.6, 0.6, 0.7))

# 供子类调用：统一血点（顶部居中）
func draw_hp_dots(y: float, tint: Color = Color(1.0, 0.4, 0.4)) -> void:
	for i in range(max_hp):
		var dx: float = (float(i) - float(max_hp - 1) / 2.0) * 12.0
		var c: Color = tint if i < hp else Color(0.3, 0.32, 0.38)
		draw_circle(Vector2(dx, y), 3.0, c)

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	var player_bottom: float = player.global_position.y + 30.0
	var from_above: bool = player_bottom < global_position.y and player.velocity.y > 0.0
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
