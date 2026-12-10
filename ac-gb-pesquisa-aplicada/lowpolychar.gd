extends CharacterBody3D

const SPEED = 5.0
const TURN_SPEED = 10.0

@onready var pivot: Node3D = $CamOrigin
@export var sens = 0.15

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pivot.top_level = true

func _input(event):
	
	if event is InputEventMouseMotion:
		pivot.rotate_y(deg_to_rad(-event.relative.x * sens))
		pivot.rotate_object_local(Vector3.RIGHT, deg_to_rad(-event.relative.y * sens))
		pivot.rotation.x = clamp(pivot.rotation.x, deg_to_rad(-90), deg_to_rad(45))

func _physics_process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	
	pivot.global_position = global_position + Vector3(0, 1.5, 0)

	var input_dir = Input.get_vector("left", "right", "up", "down")
	var cam_basis = Basis(Vector3.UP, pivot.global_rotation.y)
	var direction = (cam_basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		var target_yaw = atan2(-direction.x, -direction.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, TURN_SPEED * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
