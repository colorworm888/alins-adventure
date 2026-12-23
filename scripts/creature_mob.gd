extends Area2D

## 通用普通敌人基类：向左移动、踩踏/撞击判定、1 击消灭、专属动作音效。
## 具体敌人继承本类，重写 _draw() 绘制自己；行为差异通过 motion() 钩子实现。
## 音效由 _sfx 指定（对应 audio_manager 的函数名），在生成时播放一次。

signal stomped(points: int)
signal hit_player

@export var speed: float = 120.0
@export var points: int = 15
@export var sfx: String = ""          # 登场音效函数名，如 "frog"

var _time: float = 0.0
var _base_y: float = 0.0
var _phase: float = 0.0
var _dead: bool = false
var _audio: Node = null

func _ready() -> void:
	_base_y = position.y
	_phase = randf_range(0.0, TAU)
	_audio = get_tree().get_first_node_in_group("audio_manager")
	body_entered.connect(_on_body_entered)
	if _audio and sfx != "":
		_audio.call("play_" + sfx)

func _physics_process(delta: float) -> void:
	if _dead:
		return
	_time += delta
	position.x -= speed * delta
	motion(delta)
	if position.x < -80.0:
		queue_free()
	queue_redraw()

# 子类重写：自定义垂直运动/摆动。默认轻微上下浮动。
func motion(delta: float) -> void:
	position.y = _base_y - absf(sin(_time * 3.0 + _phase)) * 8.0

func _draw() -> void:
	draw_circle(Vector2.ZERO, 16.0, Color(0.6, 0.7, 0.6))

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return
	var player_bottom: float = player.global_position.y + 30.0
	var from_above: bool = player_bottom < global_position.y and player.velocity.y > 0.0
	_dead = true
	if from_above:
		player.call("bounce")
		stomped.emit(points)
	else:
		hit_player.emit()
	set_deferred("monitoring", false)
	queue_free()
