extends Control


@export var Shadow:DirectionalLight3D
@onready var num_label_music: Label = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/音量/音乐大小/HBoxContainer/NumLabel
@onready var num_label_sound: Label = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/音量/音效大小/HBoxContainer2/NumLabel
@onready var num_label_grass: Label = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/VBoxContainer2/草密度/HBoxContainer/NumLabel


@onready var h_slider_music: HSlider = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/音量/音乐大小/HBoxContainer/HSlider
@onready var h_slider_sound: HSlider = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/音量/音效大小/HBoxContainer2/HSlider
@onready var h_slider_grass: HSlider = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/VBoxContainer2/草密度/HBoxContainer/HSlider
@onready var check_button_shadow: CheckButton = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/VBoxContainer2/阴影/HBoxContainer/CheckButton
@onready var check_button_cztb: CheckButton = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/VBoxContainer2/垂直同步/HBoxContainer/CheckButton
@onready var check_button_kjc: CheckButton = $PanelContainer/VBoxContainer/DownMargin/VBoxContainer/VBoxContainer2/抗锯齿/HBoxContainer/CheckButton






func _ready() -> void:
	#visible = false
	#check_button_shadow.button_pressed = false
	InitSettingConfig()
	pass

# 阴影开关
func _on_check_button_toggled(toggled_on: bool) -> void:
	Shadow.shadow_enabled = toggled_on
	SettingManager.save_setting("Quality","shadow_bool",toggled_on)
	

# 垂直同步
func _on_check_button_toggled_cztb(toggled_on: bool) -> void:
	if toggled_on:
		#DisplayServer.VSYNC_ENABLED
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
		
	else:
		#DisplayServer.VSYNC_DISABLED
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	SettingManager.save_setting("Quality","cztb_bool",toggled_on)

# 抗锯齿
func _on_check_button_toggled_kjc(toggled_on: bool) -> void:
	if toggled_on:
		get_viewport().msaa_3d = Viewport.MSAA_4X
	else:
		get_viewport().msaa_3d = Viewport.MSAA_DISABLED
	SettingManager.save_setting("Quality","kjc_bool",toggled_on)
	

# 音乐大小
func _on_h_slider_value_changed_music(value: float) -> void:
	var mapped_value:float = (value - 0.5) * 20.0
	var present:float = value * 100
	SoundManager.setmusicvolume(mapped_value)
	num_label_music.text = str(int(present)) + "%"
	SettingManager.save_setting("Audio","music_slider_value",value)
	

# 音效大小
func _on_h_slider_value_changed_sound(value: float) -> void:
	var present:float = value * 100
	var mapped_value:float = (value - 0.5) * 20.0
	SoundManager.setsoundvolume(mapped_value)
	num_label_sound.text = str(int(present)) + "%"
	SettingManager.save_setting("Audio","sound_slider_value",value)
	

# 草密度
func _on_h_slider_value_changed_grass(value: float) -> void:
	var present:float = value * 100
	num_label_grass.text = str(int(present)) + "%"
	SettingManager.save_setting("Quality","grass_slider_value",value)
	
	pass # Replace with function body.


func _on_close_button_pressed_closepanel() -> void:
	visible = false



func InitSettingConfig():
	h_slider_music.value = SettingManager.get_setting("Audio","music_slider_value",0.5)
	h_slider_sound.value = SettingManager.get_setting("Audio","sound_slider_value",0.5)
	h_slider_grass.value = SettingManager.get_setting("Quality","grass_slider_value",1.0)
	check_button_shadow.button_pressed = SettingManager.get_setting("Quality","shadow_bool",true)
	check_button_cztb.button_pressed = SettingManager.get_setting("Quality","cztb_bool",false)
	check_button_kjc.button_pressed = SettingManager.get_setting("Quality","kjc_bool",false)
