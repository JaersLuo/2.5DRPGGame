extends Area3D


var playerisIn:bool = false
var dialoging:bool = false
@export var dialogue:DialogueResource
@onready var sprite_3d: Sprite3D = $Sprite3D
var is_view_changed := false
var initial_sprite_x := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Control/Label.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("startdialog") and playerisIn and !dialoging:
		DialogueManager.show_dialogue_balloon(dialogue)
		dialoging = true
		
	#print(playerisIn)
	#if Input.is_action_just_pressed("viewchange"):
		#viewchange()
	pass


func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		playerisIn = true
		$Control/Label.visible = true


func _on_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D:
		playerisIn = false
		$Control/Label.visible = false
		dialoging = false
		
		
func viewchange():
	var tween: Tween = get_tree().create_tween()
	
	if not is_view_changed:
		initial_sprite_x = sprite_3d.rotation.x
		
		tween.tween_property(sprite_3d, "rotation:x", 0.0, 1.0)
	else:
		tween.tween_property(sprite_3d, "rotation:x", initial_sprite_x, 1.0)
		
	is_view_changed = not is_view_changed
