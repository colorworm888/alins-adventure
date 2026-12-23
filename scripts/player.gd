extends CharacterBody2D

signal died
signal shield_broken

@export var speed: float = 300.0
@export var jump_velocity: float = -480.0
@export var stomp_bounce: float = -430.0
@export var max_health: int = 3

var health: int = 3
var shields: int = 0
var is_invincible: bool = false
var can_control: bool = true
var invincible_duration: float = 1.8   # 受伤无敌时长（由难度配置覆盖）
var _invincible_timer: float = 0.0
var fever_time: float = 0.0            # 狂热状态剩余时间（连击达标触发，得分翻倍 + 金光）
var _audio: Node = null

func trigger_fever(seconds: float) -> void:
	fever_time = maxf(fever_time, seconds)

func _ready() -> void:
	add_to_group("player")
	health = max_health
	_audio = get_tree().get_first_node_in_group("audio_manager")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if can_control:
		if Input.is_action_just_pressed("ui_up") and is_on_floor():
			velocity.y = jump_velocity
			if _audio:
				_audio.call("play_jump")
		var direction := Input.get_axis("ui_left", "ui_right")
		velocity.x = direction * speed
	else:
		velocity.x = 0.0

	move_and_slide()

	# 限制角色不跑出屏幕：把水平位置钳制在视口内（留出半个碰撞体宽度）
	var half_width := 20.0
	var margin := half_width + 4.0
	var view_width := get_viewport_rect().size.x
	if global_position.x < margin:
		global_position.x = margin
		velocity.x = maxf(velocity.x, 0.0)
	elif global_position.x > view_width - margin:
		global_position.x = view_width - margin
		velocity.x = minf(velocity.x, 0.0)

	# 狂热状态计时
	if fever_time > 0.0:
		fever_time = maxf(0.0, fever_time - delta)

	# 受伤后短暂无敌并闪烁
	if is_invincible:
		_invincible_timer -= delta
		visible = fmod(_invincible_timer, 0.16) > 0.08
		if _invincible_timer <= 0.0:
			is_invincible = false
			visible = true

func bounce() -> void:
	velocity.y = stomp_bounce

func take_damage() -> void:
	if is_invincible or not can_control:
		return
	# 护盾优先抵挡一次伤害，不掉血
	if shields > 0:
		shields -= 1
		shield_broken.emit()
		is_invincible = true
		_invincible_timer = 1.0
		return
	health -= 1
	if health <= 0:
		can_control = false
		velocity.x = 0.0
		died.emit()
		return
	is_invincible = true
	_invincible_timer = invincible_duration

func add_shield() -> void:
	shields += 1

func heal(amount: int = 1) -> bool:
	# 回血，最多不超过 max_health；返回是否真正回血
	if health >= max_health:
		return false
	health = mini(health + amount, max_health)
	return true