extends Control

@onready var grid: GridContainer = $CenterContainer/PanelContainer/VBoxContainer/MarginContainer/Grid
@onready var close_button: Button = $CenterContainer/PanelContainer/VBoxContainer/MarginContainer2/TitleBar/CloseButton

const SLOT_SCENE = preload("res://Scenes/UI/item_slot.tscn")

func _ready():
	close_button.pressed.connect(_on_close_button_pressed)
	
	for i in range(Inventory.SLOT_COUNT):
		var slot = SLOT_SCENE.instantiate()
		slot.slot_index = i
		grid.add_child(slot)
	Inventory.load_from_file()
	
	#Inventory.add_item("1",1)
	#Inventory.add_item("5",1)
	#Inventory.add_item("6",1)
	#Inventory.add_item("7",1)
	#Inventory.add_item("8",2)
	#Inventory.add_item("3",2)
	#Inventory.save_to_file()
	

func _on_close_button_pressed():
	visible = false
