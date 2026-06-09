extends Node

# 物品原型字典，key为物品id
var items: Dictionary = {}

func _ready():
	# 加载所有物品资源。这里假设你把 .tres 文件都放在 res://assets/items/ 下
	var dir = DirAccess.open("res://assets/items/")
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if file_name.ends_with(".tres"):
				var item: ItemData = load("res://assets/items/" + file_name)
				items[item.id] = item
			file_name = dir.get_next()
		dir.list_dir_end()

# 根据id获取物品数据
func get_item(id: String) -> ItemData:
	return items.get(id, null)
