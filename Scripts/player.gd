extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@onready var animated_sprite_2d: AnimatedSprite2D = $"SubViewport/2DModel/AnimatedSprite2D"
@onready var spring_arm_3d: SpringArm3D = $SpringArm3D
@onready var sprite_3d: Sprite3D = $Sprite3D
@onready var camera_3d: Camera3D = $SpringArm3D/Camera3D

var is_view_changed := false
var initial_spring_arm_x := 0.0
var initial_sprite_x := 0.0
var initial_camera_fov := 0.0

var was_moving := false


func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("viewchange"):
		viewchange()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY


	var input_dir := Input.get_vector("left", "right", "up", "down")
	var is_moving := input_dir != Vector2.ZERO
	if is_moving and not was_moving:
		SoundManager.walksound_p()
	elif not is_moving and was_moving:
		SoundManager.walksound_s()
	was_moving = is_moving
	#print(input_dir)
	if input_dir:
		if input_dir.x < 0 and input_dir.y < 0:
			animated_sprite_2d.play("walk_BLR")
			animated_sprite_2d.flip_h = false
		elif input_dir.x > 0 and input_dir.y < 0:
			animated_sprite_2d.play("walk_BLR")
			animated_sprite_2d.flip_h = true
		elif input_dir.x < 0 and input_dir.y > 0:
			animated_sprite_2d.play("walk_FLR")
			animated_sprite_2d.flip_h = false
		elif input_dir.x > 0 and input_dir.y > 0:
			animated_sprite_2d.play("walk_FLR")
			animated_sprite_2d.flip_h = true
		elif input_dir.x < 0:
			animated_sprite_2d.play("walk_LR")
			animated_sprite_2d.flip_h = false
		elif input_dir.x > 0:
			animated_sprite_2d.play("walk_LR")
			animated_sprite_2d.flip_h = true
		elif input_dir.y > 0:
			animated_sprite_2d.play("walk_Front")
		else:
			animated_sprite_2d.play("walk_Back")
	else:
		animated_sprite_2d.play("idle")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		#print(direction)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


#func _input(event: InputEvent) -> void:
	#if event is Input.




func viewchange():
	var tween: Tween = get_tree().create_tween()
	
	if not is_view_changed:
		initial_spring_arm_x = spring_arm_3d.rotation.x
		#initial_sprite_x = sprite_3d.rotation.x
		initial_camera_fov = camera_3d.fov
		
		tween.tween_property(spring_arm_3d, "rotation:x", 0.0, 1.0)
		#tween.parallel().tween_property(sprite_3d, "rotation:x", 0.0, 1.0)
		tween.parallel().tween_property(camera_3d, "fov", 105, 1.0)
	else:
		tween.tween_property(spring_arm_3d, "rotation:x", initial_spring_arm_x, 1.0)
		#tween.parallel().tween_property(sprite_3d, "rotation:x", initial_sprite_x, 1.0)
		tween.parallel().tween_property(camera_3d, "fov", initial_camera_fov, 1.0)
	
	is_view_changed = not is_view_changed
