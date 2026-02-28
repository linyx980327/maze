extends CharacterBody2D

# --- 可調整參數 ---
@export var speed: float = 200.0         # 移動速度
@export var attack_interval: float = 0.8  # 自動攻擊間隔 (秒)
@export var max_health: int = 3          # 最大血量

# --- 內部變數 ---
var attack_timer: float = 0.0
var current_health: int = 3
var is_invincible: bool = false
var has_key: bool = false

# 取得節點引用 (請確認名稱與妳的場景樹一致)
@onready var sprite = $AnimatedSprite2D
@onready var attack_area = $AttackPivot/attack_area  # 妳的大圓圈 Area2D
@onready var collision = $CollisionShape2D

func _ready():
	add_to_group("Player") # 方便敵人辨認妳
	current_health = max_health
	sprite.play("idle")

func _physics_process(delta: float):
	# 1. 四向移動 (取消重力)
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()

	# 處理翻轉 (受傷無敵期間仍然更新方向，但不覆蓋動畫)
	if direction.x != 0:
		sprite.flip_h = direction.x < 0
		attack_area.scale.x = -1 if direction.x < 0 else 1

	# 只在非無敵狀態才切換移動/待機動畫，避免打斷受傷動畫
	if not is_invincible:
		if direction != Vector2.ZERO:
			sprite.play("movement")
		else:
			sprite.play("idle")

	# 2. 自動攻擊邏輯
	attack_timer += delta
	if attack_timer >= attack_interval:
		perform_auto_attack()

# 執行自動攻擊判定的函數
func perform_auto_attack():
	# 取得目前在攻擊範圍內的所有物理物件（敵人、箱子）
	var targets = attack_area.get_overlapping_bodies()
	var hit_something = false

	for body in targets:
		# 排除自身，檢查目標是否有受傷函數
		if body != self and body.has_method("take_damage"):
			body.take_damage(1)
			hit_something = true

	if hit_something:
		sprite.play("attack") # 播放攻擊動畫
		attack_timer = 0.0    # 重置計時器

# 玩家受傷函數
func take_damage(amount: int):
	if is_invincible:
		return
	is_invincible = true
	current_health -= amount
	print("玩家血量：", current_health)

	if current_health <= 0:
		die()
		return

	# 播放受傷動畫，期間無敵
	sprite.play("take_damage")
	await sprite.animation_finished
	is_invincible = false

# 死亡處理
func die():
	set_physics_process(false) # 停止移動
	sprite.play("death")
	await sprite.animation_finished
	# 這裡連動妳剛才設定好的全域腳本重開遊戲
	Gamemanagr.reset_game()
