extends Node

signal inventory_changed
const SAVE_PATH = "user://inventory_save.json"

# 背包槽位数量
const SLOT_COUNT = 20

# 存储每个槽位的物品信息：{ "item_id": "", "quantity": 0 }
# 如果槽位为空，则为 { "item_id": "", "quantity": 0 }
var slots: Array = [] 


func _ready():
	# 初始化槽位
	for i in range(SLOT_COUNT):
		slots.append({ "item_id": "", "quantity": 0 })

# 尝试添加物品，返回实际成功添加的数量
func add_item(item_id: String, quantity: int) -> int:
	var item_data = ItemDB.get_item(item_id)
	if not item_data:
		return 0
	var remaining = quantity
	
	# 先尝试堆叠到已有槽位
	if item_data.stackable:
		for i in range(SLOT_COUNT):
			if slots[i].item_id == item_id and slots[i].quantity < item_data.max_stack:
				var space = item_data.max_stack - slots[i].quantity
				var add = min(remaining, space)
				slots[i].quantity += add
				remaining -= add
				if remaining <= 0:
					break
	
	# 若还有剩余，放入空槽位
	while remaining > 0:
		var empty_slot = -1
		for i in range(SLOT_COUNT):
			if slots[i].item_id == "":
				empty_slot = i
				break
		if empty_slot == -1:
			break  # 背包已满
		
		var add = min(remaining, item_data.max_stack if item_data.stackable else 1)
		slots[empty_slot] = { "item_id": item_id, "quantity": add }
		remaining -= add
	
	emit_signal("inventory_changed")
	var actually_added = quantity - remaining
	if actually_added > 0:
		NotificationMgr.show_item(item_id,actually_added)
		emit_signal("inventory_changed")
	return actually_added

# 移除指定数量物品，返回实际移除数量
func remove_item(slot_index: int, quantity: int) -> int:
	if slot_index < 0 or slot_index >= SLOT_COUNT:
		return 0
	var slot = slots[slot_index]
	if slot.item_id == "":
		return 0
	var removed = min(quantity, slot.quantity)
	slot.quantity -= removed
	if slot.quantity <= 0:
		slot.item_id = ""
		slot.quantity = 0
	emit_signal("inventory_changed")
	return removed

# 交换或移动物品（用于拖拽）
func swap_slots(from_idx: int, to_idx: int):
	if from_idx == to_idx:
		return
	var temp = slots[from_idx].duplicate(true)
	slots[from_idx] = slots[to_idx].duplicate(true)
	slots[to_idx] = temp
	emit_signal("inventory_changed")

# 将背包数据转换为可序列化的数组
func serialize() -> Array:
	return slots.duplicate(true)

# 从数组恢复背包数据
func deserialize(data: Array):
	slots.clear()
	for item in data:
		if item is Dictionary:
			slots.append(item.duplicate(true))
		else:
			slots.append({ "item_id": "", "quantity": 0 })
	# 补足槽位数
	while slots.size() < SLOT_COUNT:
		slots.append({ "item_id": "", "quantity": 0 })
	emit_signal("inventory_changed")


func save_to_file():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		var json_string = JSON.stringify(serialize(), "\t")  # 带缩进便于阅读
		file.store_string(json_string)
		file.close()
		print("背包已保存")

func load_from_file():
	if not FileAccess.file_exists(SAVE_PATH):
		print("存档不存在，使用空背包")
		return
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file:
		var json_string = file.get_as_text()
		file.close()
		var json = JSON.new()
		var error = json.parse(json_string)
		if error == OK:
			var data = json.data
			if data is Array:
				deserialize(data)
				print("背包已加载")
		else:
			print("JSON 解析错误")
