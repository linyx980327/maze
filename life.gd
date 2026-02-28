extends Node2D # 或者是您的根節點類型

# 使用陣列來存放三個愛心子節點
# 確保您的子節點名稱與場景樹中的一致
@onready var hearts = [$AnimatedSprite2D, $AnimatedSprite2D2, $AnimatedSprite2D3]
var current_health : int = 3

func _ready():
	# 遊戲開始時，確保所有愛心都在播放動畫
	for heart in hearts:
		if heart is AnimatedSprite2D:
			heart.play("default") # 確保您的動畫名稱叫 default
	
	# 測試用：您可以取消下面這一行的註解來看看執行效果
	# lose_health()

# 未來由「炸彈」或「敵人」觸發的扣血功能
func lose_health():
	if current_health > 0:
		current_health -= 1
		# 隱藏最後一顆剩下的愛心
		hearts[current_health].visible = false
		print("失去一顆心！剩餘血量：", current_health)
	
	if current_health <= 0:
		on_game_over()

# 當血量歸零時執行的邏輯
func on_game_over():
	print("遊戲結束！")
	$"../GameOver".visible = true
	# 這裡可以放置重新載入關卡或顯示死亡畫面的程式碼

# --- 未來連動註解區 ---
# 之後炸彈或敵人的程式碼可以這樣寫：
# func _on_body_entered(body):
#     if body.name == "Player":
#         get_node("/root/PathToLifeNode").lose_health()
