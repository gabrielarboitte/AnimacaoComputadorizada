extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.speed_scale = 1.0
	animation_player.play("rigIdleT")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("um"):
		animation_player.speed_scale = 1.0
		animation_player.play("rigIdleT")
	
	if Input.is_action_just_pressed("dois"):
		animation_player.speed_scale = 1.0
		animation_player.play("rigMain")
	
	if Input.is_action_just_pressed("tres"):
		animation_player.play("dance")
		animation_player.speed_scale = 1.5
	
	if Input.is_action_just_pressed("quatro"):
		animation_player.speed_scale = 1.0
		animation_player.play("socos")
