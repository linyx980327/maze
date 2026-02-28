extends CharacterBody2D

var speed = 100.0  # 移動速度
var direction = 1  # 1 是向右，-1 是向左

func _physics_process(delta):
	# 1. 處理重力（讓骷髏兵不會飄起來）
	if not is_on_floor():
		velocity.y += 980 * delta

	# 2. 設定水平移動
	velocity.x = direction * speed
	
	# 3. 執行移動與滑動
	move_and_slide()

	# 4. 播放走路動畫 (確認你的動畫名稱叫 movement)
	$AnimatedSprite2D.play("movement")

	# 5. 撞牆就轉頭
	if is_on_wall():
		direction *= -1
		# 讓圖片也跟著翻轉
		$AnimatedSprite2D.flip_h = direction < 0
