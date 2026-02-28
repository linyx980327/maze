extends Area2D

@export_file("*.tscn") var next_scene_path: String
@onready var anim = $AnimatedSprite2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name.contains("player") or body.is_in_group("player"):
		# 檢查玩家是否有鑰匙
		if body.get("has_key") == true:
			open_and_leave()
		else:
			print("你需要鑰匙才能開門！")

func open_and_leave():
	anim.play("opening")
	await get_tree().create_timer(0.6).timeout
	var main = get_tree().current_scene
	main._on_game_finish_triggered()
