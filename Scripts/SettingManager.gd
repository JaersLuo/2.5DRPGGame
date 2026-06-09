extends Node



const  PATH = "user://settings.cfg"
var config = ConfigFile.new()

enum Section{
	VIDEO,
	AUDIO,
	GAMEPLAY
}


func _ready() -> void:
	load_settings()

# 加载所有设置
func load_settings() -> void:
	var err = config.load(PATH)
	if err != OK:
		print("设置文件加载失败！")
		return
	else:
		print("设置文件加载成功！")

# 获取配置
func get_setting(section:String, key:String, default):
	return config.get_value(section,key,default)


# 保存配置
func save_setting(section:String, key:String, value) -> void:
	config.set_value(section,key,value)
	config.save(PATH)
