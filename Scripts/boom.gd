extends Area2D

# 設定炸彈造成的傷害
@export var damage: int = 1
@onready var anim = $AnimatedSprite2D

func _ready():
	# 連結碰撞訊號
	body_entered.connect(_on_body_entered)
	# 播放預設動畫（如點火狀態）
	if anim.sprite_frames.has_animation("bomb"):
		anim.play("bomb")

func _on_body_entered(body):
	# 偵測是否撞到玩家 (檢查名稱或群組)
	if body.name.contains("Player") or body.is_in_group("player"):
		explode()

func explode():
	print("炸彈爆炸！扣除愛心")
	
	# --- 與愛心條連動的部分 ---
	# 假設您的愛心 UI 節點名稱為 LifeUI，且放在主場景中
	# 您可以透過 get_tree().call_group 或 get_node 來尋找它
	var life_ui = get_tree().get_first_node_in_group("ui_life")
	if life_ui and life_ui.has_method("lose_health"):
		life_ui.lose_health()
	
	# 播放爆炸動畫後消失
	if anim.sprite_frames.has_animation("boom"):
		anim.play("boom")
		await anim.animation_finished
	
	queue_free()
