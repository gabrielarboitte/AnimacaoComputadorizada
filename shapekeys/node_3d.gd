#ex3

extends Node3D

@export var suzane_shape_keys: Node3D

@export var key_1_h_slider: HSlider
@export var key_2_h_slider: HSlider

func _process(delta: float) -> void:
	var meshin = suzane_shape_keys.get_node("Suzanne")
	
#region codigo nao usado
	#if Input.is_action_just_pressed("zero"):
		#meshin.set("blend_shapes/Key 1", 0.0)
		#meshin.set("blend_shapes/Key 2", 0.0)
	#
	#if Input.is_action_just_pressed("um"):
		#meshin.set("blend_shapes/Key 2", 0.0)
		#meshin.set("blend_shapes/Key 1", 1.0)
	#
	#if Input.is_action_just_pressed("dois"):
		#meshin.set("blend_shapes/Key 1", 0.0)
		#meshin.set("blend_shapes/Key 2", 1.0)
	#
	#if Input.is_action_just_pressed("tres"):
		#meshin.set("blend_shapes/Key 1", 1.0)
		#meshin.set("blend_shapes/Key 2", 1.0)
#endregion
	
	# ---------------------------------- #
	var animb = suzane_shape_keys.get_node("AnimationPlayer")
	
	if !animb.is_playing():
		meshin.set("blend_shapes/Key 1", key_1_h_slider.value) 
		meshin.set("blend_shapes/Key 2", key_2_h_slider.value)


func _on_button_pressed() -> void:
	var animp = suzane_shape_keys.get_node("AnimationPlayer")
	#print("1")
	animp.play("new_animation")
	#print("2")
