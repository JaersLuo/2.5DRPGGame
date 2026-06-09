extends PanelContainer

@export var slot_index: int = 0


@onready var icon_texture: TextureRect = $TextureRect
@onready var quantity_label: Label = $Label

var item_id: String = ""
var quantity: int = 0

# tip
var tooltip: Control = null

func _ready():
	# 连接背包更新信号
	Inventory.inventory_changed.connect(_on_inventory_changed)
	_refresh()
	
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

func _refresh():
	var slot_data = Inventory.slots[slot_index]
	item_id = slot_data.item_id
	quantity = slot_data.quantity
	
	if item_id != "":
		var item = ItemDB.get_item(item_id)
		if item:
			icon_texture.texture = item.icon
		quantity_label.text = str(quantity) if quantity > 1 else ""
	else:
		icon_texture.texture = null
		quantity_label.text = ""

func _on_inventory_changed():
	_refresh()

# ---------- 拖拽支持 ----------
func _get_drag_data(at_position: Vector2) -> Variant:
	if item_id == "":
		return null
	
	# 创建一个半透明的预览控件
	var preview = TextureRect.new()
	preview.texture = icon_texture.texture
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	preview.custom_minimum_size = Vector2(64, 64)
	
	set_drag_preview(preview)
	
	# 返回拖拽数据：包括来源槽位和物品信息
	return { "slot_index": slot_index, "item_id": item_id, "quantity": quantity }

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.has("slot_index")

func _drop_data(at_position: Vector2, data: Variant) -> void:
	if not data is Dictionary:
		return
	var from_slot = data.slot_index
	Inventory.swap_slots(from_slot, slot_index)

# 鼠标进入高亮+提示窗
func _on_mouse_entered():
	if item_id == "":
		return
	modulate = Color(1.4,1.4,1.4,1)
	var item = ItemDB.get_item(item_id)
	if not item:
		return
	
	var TooltipScene = load("res://Scenes/UI/tooltip.tscn")
	tooltip = TooltipScene.instantiate()
	
	# 设置内容
	var name_label = tooltip.get_node("VBoxContainer/NameLabel") as Label
	var desc_label = tooltip.get_node("VBoxContainer/DescLabel") as Label
	name_label.text = item.name
	desc_label.text = item.description
	
	# 4. 找到提示框容器并添加
	var layer = get_tree().get_first_node_in_group("tooltip_layer")
	if layer:
		layer.add_child(tooltip)
	else:
		# 如果没有组，退回到当前根节点
		get_tree().root.add_child(tooltip)
	
	# 5. 定位提示框（放在格子右侧）
	# 等待一帧确保 tooltip 的尺寸计算正确
	await get_tree().process_frame
	var slot_global_pos = global_position
	var slot_size = size
	# 提示框偏移，可根据实际调整
	var offset = Vector2(slot_size.x + 10, 0)
	tooltip.global_position = slot_global_pos + offset
	
	# 避免提示框超出屏幕
	var screen_size = get_viewport().get_visible_rect().size
	var tooltip_size = tooltip.size
	if tooltip.global_position.x + tooltip_size.x > screen_size.x:
		tooltip.global_position.x = slot_global_pos.x - tooltip_size.x - 10
	if tooltip.global_position.y + tooltip_size.y > screen_size.y:
		tooltip.global_position.y = screen_size.y - tooltip_size.y - 10
	
func _on_mouse_exited():
	modulate = Color.WHITE
	if tooltip:
		tooltip.queue_free()
		tooltip = null
