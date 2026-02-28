extends StaticBody2D

@export var health: int = 3
var has_key: bool = false

# 使用檔案路徑載入，避免 UID 錯誤
const KEY_SCENE = preload("res://Scene/key.tscn")

@onready var sprite = $AnimatedSprite2D

func _ready():
	sprite.play("idle")

# 被玩家攻擊時呼叫
func take_damage(amount: int):
	if health <= 0: return
	
	health -= amount
	sprite.play("hit")
	
	await sprite.animation_finished
	if health > 0:
		sprite.play("idle")
	else:
		destroy_box()

func destroy_box():
	sprite.play("broke")
	if has_key == false:
		spawn_key()
	
	await sprite.animation_finished
	queue_free()

func spawn_key():
	var key_inst = KEY_SCENE.instantiate()
	get_parent().add_child(key_inst)
	key_inst.global_position = global_position
