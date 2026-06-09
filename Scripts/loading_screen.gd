extends CanvasLayer

signal loading_screen_ready


@export var animation_player: AnimationPlayer

func _ready() -> void:
	await animation_player.animation_finished
	self.queue_free()
