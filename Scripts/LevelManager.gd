extends Node2D

@onready var container = $"../LevelContainer"
@onready var player = get_tree().get_first_node_in_group("player") 

var current_level: Node = null
@export var level_index: int = 1

func load_level(index: int):
	# 處理舊關卡
	if current_level:
		container.remove_child(current_level) # 立即從場景樹移除，避免干擾群組搜尋
		current_level.queue_free()
		current_level = null

	# 檢查並載入新場景資源
	var scene_path = "res://Scene/level_%d.tscn" % index
	if not ResourceLoader.exists(scene_path):
		push_error("關卡不存在: " + scene_path)
		return

	var scene = load(scene_path)
	current_level = scene.instantiate()
	container.add_child(current_level)

	# 移動玩家到出生點
	# 使用 await 等待一幀，確保新場景的節點都已經進入 Ready 狀態
	await get_tree().process_frame
	
	var spawn = get_tree().get_first_node_in_group("spawn_point")
	if spawn and player:
		player.global_position = spawn.global_position
	else:
		push_warning("找不到出生點或玩家節點")
	
