extends Control

@export var scene_path := preload("res://Scenes/MainScene/Start.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		self.visible = true
		


func _on_返回主页_pressed() -> void:
	Inventory.save_to_file()
	get_tree().change_scene_to_packed(scene_path)



func _on_退出游戏_pressed() -> void:
	Inventory.save_to_file()
	get_tree().quit()


func _on_关闭_pressed() -> void:
	self.visible = false
