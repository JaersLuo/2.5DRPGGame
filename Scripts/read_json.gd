extends Control

# 节点就绪时自动加载
func _ready() -> void:
	# 请根据实际存放位置修改路径（res:// 表示项目资源目录）
	var file_path = "res://Resource/Dialog.json"
	var data = load_json_data(file_path)
	
	# 解析成功后处理数据
	if not data.is_empty():
		process_data(data)

# 读取并解析 JSON 文件
func load_json_data(file_path: String) -> Array:
	# 1. 打开文件
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		push_error("无法打开文件: %s (错误码: %d)" % [file_path, FileAccess.get_open_error()])
		return []
	
	# 2. 读取全部内容并关闭文件
	var json_string = file.get_as_text()
	file.close()
	
	# 3. 解析 JSON
	var json_parser = JSON.new()
	var parse_result = json_parser.parse(json_string)
	if parse_result != OK:
		push_error("JSON 解析失败: %s (行号: %d)" % [json_parser.get_error_message(), json_parser.get_error_line()])
		return []
	
	# 4. 验证数据结构并返回
	var data = json_parser.data
	if data is Array:
		return data
	else:
		push_error("JSON 根节点不是数组格式，请检查文件内容。")
		return []

# 示例：遍历并提取字段
func process_data(data: Array) -> void:
	for item in data:
		if item is Dictionary:
			var name: String = item.get("name", "")
			var is_player: bool = item.get("isplayer", false)
			var content: String = item.get("content", "")
			
			print("名称: %s | 是否为玩家: %s | 内容: %s" % [name, is_player, content])
