extends Area2D

signal stomped(points: int)
signal hit_player

@export var speed: float = 130.0
@export var points: int = 10

var _dead := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	# 从右向左移动，离开屏幕后自动销毁
	position.x -= speed * delta
	if position.x < -80.0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if _dead:
		return
	var player := body as CharacterBody2D
	if player == null or not player.is_in_group("player"):
		return

	# 玩家底部高于敌人中心 = 踩踏；否则算撞到敌人
	var player_bottom := player.global_position.y + 30.0
	var from_above := player_bottom < global_position.y and player.velocity.y > 0.0
	_dead = true
	if from_above:
		player.call("bounce")
		stomped.emit(points)
	else:
		hit_player.emit()
	_die()

func _die() -> void:
	# 在信号回调中不能直接改 monitoring，需延迟到帧末
	set_deferred("monitoring", false)
	queue_free()
