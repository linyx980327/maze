extends Area2D

func _ready():
	# 連結碰撞信號
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name.contains("player") or body.is_in_group("player"):
		# 強制設定變數，並印出結果確認
		body.set("has_key", true) 
		print("玩家目前的鑰匙狀態:", body.get("has_key")) 
		collect()

func collect():
	print("撿到鑰匙了！")
	queue_free()

func _process(_delta):
	# 讓鑰匙在地上飄動
	position.y += sin(Time.get_ticks_msec() * 0.005) * 0.2
