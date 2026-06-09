extends Node

@export var MusicPlayer: AudioStreamPlayer
@export var SoundPlayer: AudioStreamPlayer
@export var EnvPlayer: AudioStreamPlayer
@export var GetStmPlayer: AudioStreamPlayer

# 记录检查器中设置的初始音量
var initial_music_db: float
var initial_env_db: float
var initial_sound_db: float
var initial_getstm_db: float



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MusicPlayer.play()
	EnvPlayer.play()
	#walksound_p()
	#GetStmPlayer.play()
	# 设置初始音量变量
	initial_music_db = MusicPlayer.volume_db
	initial_env_db   = EnvPlayer.volume_db
	initial_sound_db = SoundPlayer.volume_db
	initial_getstm_db = GetStmPlayer.volume_db


func walksound_p():
	SoundPlayer.play()



func walksound_s():
	SoundPlayer.stop()

func getstmsound_p():
	GetStmPlayer.play()
	
# 设置背景音乐音量大小函数
func setmusicvolume(offset_db: float):
	#var f_m_value:float = MusicPlayer.volume_db + volume
	#var f_e_value:float = EnvPlayer.volume_db + volume
	MusicPlayer.volume_db = initial_music_db + offset_db
	EnvPlayer.volume_db = initial_env_db + offset_db

# 设置音效音量大小函数
func setsoundvolume(offset_db: float):
	#var f_s_value:float = SoundPlayer.volume_db + volume
	#var f_walk_value:float = GetStmPlayer.volume_db + volume
	SoundPlayer.volume_db = initial_sound_db + offset_db
	GetStmPlayer.volume_db = initial_getstm_db + offset_db
	
