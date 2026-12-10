extends CharacterBody3D

const SPEED = 5.0
const TURN_SPEED = 10.0

@onready var pivot: Node3D = $CamOrigin
@onready var anim: AnimationPlayer = $AnimationPlayer
@export var sens = 0.15

var idle_state := State.new()
var walking_state := State.new()
var dance_state := State.new()
var punch_state := State.new()

var current_state: State = State.new():
	set(value):
		if value == current_state:
			return
		current_state.exit.call()
		current_state = value
		current_state.enter.call()

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pivot.top_level = true

	idle_state.enter = idle_enter
	idle_state.process = idle_process
	idle_state.input = default_input

	walking_state.enter = walking_enter
	walking_state.process = walking_process
	walking_state.input = default_input

	dance_state.enter = dance_enter
	dance_state.process = dance_process
	dance_state.input = dance_input

	punch_state.enter = punch_enter
	punch_state.exit = punch_exit
	punch_state.process = punch_process

	current_state = idle_state

func _input(event):
	if event is InputEventMouseMotion:
		pivot.rotate_y(deg_to_rad(-event.relative.x * sens))
		pivot.rotate_object_local(Vector3.RIGHT, deg_to_rad(-event.relative.y * sens))
		pivot.rotation.x = clamp(pivot.rotation.x, deg_to_rad(-90), deg_to_rad(45))
	current_state.input.call(event)

func _physics_process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	
	pivot.global_position = global_position + Vector3(0, 1.5, 0)
	
	current_state.process.call(delta)
	move_and_slide()

func get_direction() -> Vector3:
	var input_dir = Input.get_vector("left", "right", "up", "down")
	
	var cam_basis = Basis(Vector3.UP, pivot.global_rotation.y)
	return (cam_basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

func move_player(direction: Vector3, delta: float):
	velocity.x = direction.x * SPEED
	velocity.z = direction.z * SPEED
	
	var target_yaw = atan2(-direction.x, -direction.z)
	rotation.y = lerp_angle(rotation.y, target_yaw, TURN_SPEED * delta)

func stop_player():
	velocity.x = move_toward(velocity.x, 0, SPEED)
	velocity.z = move_toward(velocity.z, 0, SPEED)

#idle

func idle_enter():
	anim.play("rigIdleT")

func idle_process(delta: float):
	if get_direction():
		current_state = walking_state
		return
	stop_player()

#walk
func walking_enter():
	anim.play("rigMain")
	anim.speed_scale = 1.0

func walking_process(delta: float):
	var direction = get_direction()
	if not direction:
		current_state = idle_state
		return
	move_player(direction, delta)

#dança/emote
func dance_enter():
	anim.play("dance")
	anim.speed_scale = 1.5

func dance_process(delta: float):
	if get_direction():
		current_state = walking_state
		return
	stop_player()

func dance_input(event: InputEvent):
	if event.is_action_pressed("dance"):
		current_state = idle_state

#soco
func punch_enter():
	anim.play("socos")
	anim.animation_finished.connect(punch_finished)
	anim.speed_scale = 1.0

func punch_exit():
	anim.animation_finished.disconnect(punch_finished)

func punch_process(delta: float):
	stop_player()

func punch_finished(_anim_name: StringName):
	current_state = idle_state

# ############################################
func default_input(event: InputEvent):
	if event.is_action_pressed("punch"):
		current_state = punch_state
	elif event.is_action_pressed("dance"):
		current_state = dance_state
