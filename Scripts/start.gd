extends Control
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var color_rect_2: ColorRect = $ColorRect2
@onready var animation_player: AnimationPlayer = $ColorRect2/AnimationPlayer

@export var next_scene_path := preload("res://Scenes/MainScene/main.tscn")
@onready var 进度条: TextureRect = $ColorRect2/HBoxContainer/进度条

var progresslavlue:float = 0.3

var mat: ShaderMaterial
func _on_button_pressed() -> void:
	color_rect_2.visible = true
	animation_player.play("visible")



func _ready():
	color_rect_2.visible = false



func load_scene():
	get_tree().change_scene_to_packed(next_scene_path)
