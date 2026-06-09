extends Node

const NOTIFICATION_SCENE = preload("res://Scenes/UI/floating_item_notification.tscn")
var notification_layer: CanvasLayer

func _ready():
	# 创建一个最顶层的 CanvasLayer 来承载所有通知
	notification_layer = CanvasLayer.new()
	notification_layer.layer = 128   # 数值越大越靠前
	notification_layer.name = "NotificationLayer"
	# 确保场景树已准备好再添加
	await get_tree().process_frame
	get_tree().root.add_child(notification_layer)

# 显示物品获得提示
func show_item(item_id: String, quantity: int):
	var item_data = ItemDB.get_item(item_id)
	if item_data == null:
		return
	
	var notification = NOTIFICATION_SCENE.instantiate()
	notification_layer.add_child(notification)
	notification.initialize(item_data, quantity)
	SoundManager.getstmsound_p()
