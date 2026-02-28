extends CharacterBody2D

var speed = 100.0
var direction = 1
var is_dead = false # 增加一個變數紀錄是否死亡

func _physics_process(delta):
	# 如果死了，就停止所有動作，只播死亡動畫
	if is_dead:
		return 

	# 1. 處理重力
	if not is_on_floor():
		velocity.y += 980 * delta

	# 2. 移動邏輯
	velocity.x = direction * speed
	move_and_slide()
	
	# 3. 走路動畫
	$AnimatedSprite2D.play("movement")

	# 4. 撞牆轉頭
	if is_on_wall():
		direction *= -1
		$AnimatedSprite2D.flip_h = direction < 0

# 這是受傷/死亡的觸發函數 (之後讓玩家呼叫)
func die():
	is_dead = true
	velocity = Vector2.ZERO # 停下來
	
	# 這裡就是你處理多個死亡動畫的地方！
	# 可以隨機選一個，或根據條件選一個
	if randf() > 0.5:
		$AnimatedSprite2D.play("death1")
	else:
		$AnimatedSprite2D.play("death2")
