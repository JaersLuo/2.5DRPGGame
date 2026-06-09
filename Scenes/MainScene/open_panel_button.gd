extends Control

@export var settingpanel:Control
@export var packpanel:Control
@onready var 设置button: Button = $PanelContainer/设置Button
@onready var 背包button: Button = $PanelContainer2/背包Button


func _on_设置button_pressed() -> void:
	if not packpanel.visible:
		settingpanel.visible = true


func _on_背包button_pressed() -> void:
	if not settingpanel.visible:
		packpanel.visible = true

#
#func _on_panel_container_mouse_entered_setting() -> void:
	#settingbut.modulate = Color(1.4,1.4,1.4,1)
#
#
#func _on_panel_container_mouse_exited() -> void:
	#settingbut.modulate = Color.WHITE
#


func _on_设置button_mouse_entered() -> void:
	设置button.modulate = Color(1.8,1.8,1.8,1)


func _on_设置button_mouse_exited() -> void:
	设置button.modulate = Color.WHITE


func _on_背包button_mouse_entered() -> void:
	背包button.modulate = Color(1.8,1.8,1.8,1)


func _on_背包button_mouse_exited() -> void:
	背包button.modulate = Color.WHITE
