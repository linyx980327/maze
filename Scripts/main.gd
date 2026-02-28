extends Node2D

# 1. 定義 UI 節點
@onready var game_over_ui = $CanvasLayer/GameOver
@onready var game_finish_ui = $CanvasLayer/ColorRect

func _ready() -> void:
	game_over_ui.visible = false
	game_finish_ui.visible = false
	# 確保遊戲開始時不是暫停的
	get_tree().paused = false 
	$LevelManger.load_level(1)

# 當玩家死亡或觸發結束時呼叫此函式
func _on_game_over_triggered():
	game_over_ui.visible = true
	get_tree().paused = true # 停止所有物理運算，角色自然就不能動了

func _on_reload_pressed() -> void:
	get_tree().paused = false # 必須先解除暫停！
	get_tree().reload_current_scene()

func _on_button_pressed() -> void:
	get_tree().quit()

func _on_game_finish_triggered():
	game_finish_ui.visible = true  # 顯示你定義的 ColorRect (過關畫面)
	get_tree().paused = true       # 同樣暫停遊戲，防止玩家繼續移動
