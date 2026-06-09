extends Control

@onready var icon: TextureRect = $PanelContainer/HBoxContainer/TextureRect
@onready var label: Label = $PanelContainer/HBoxContainer/Label

# 动画参数
@export var fade_in_duration: float = 0.25
@export var display_duration: float = 1.5
@export var fade_out_duration: float = 0.5

#@export var test:ItemData

# 初始化显示内容并播放动画
func initialize(item_data: ItemData, quantity: int):
	# 设置图标和文本
	icon.texture = item_data.icon
	label.text = "%s x%d" % [item_data.name, quantity]
	
	# 使用 Tween 制作淡入 → 停留 → 淡出 → 销毁
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, fade_in_duration)
	tween.tween_interval(display_duration)
	tween.tween_property(self, "modulate:a", 0.0, fade_out_duration)
	tween.tween_callback(queue_free)


#func _ready() -> void:
	#initialize(test,1)
