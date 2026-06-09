extends Node


@onready var inventory_ui: Control = $"../InventoryUI"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("tab") and !inventory_ui.visible:
		inventory_ui.visible = true
